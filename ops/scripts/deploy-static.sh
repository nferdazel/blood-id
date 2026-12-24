#!/usr/bin/env bash
# deploy-static.sh: render and publish the book site on the VPS (blood.qouver.com).
#
# Called by the adnanh/webhook daemon with arguments:
#   $1 = repository.name ("blood-id")
#   $2 = ref              ("refs/heads/main")
#
# Unlike a service deploy, this uses no podman, no image tags such as :local or :prev,
# and no migration. It keeps the deploy contract: fail-closed ref guard, flock,
# idempotent fetch/reset, symlink swap, and health check.
# Static sites also wait for the check named `Gate` on the exact commit.
#
# Rollback: the `current` symlink (web) points to one release directory. `previous`
# holds the earlier release. If the health check fails, the symlink returns to `previous`.
set -euo pipefail

REPO="${1:-blood-id}"
REF="${2:-}"

APP_DIR="${BLOODID_APP_DIR:-/srv/qouver/apps/blood-id}"
MONO_DIR="$APP_DIR/monorepo"
WEB_LINK="$APP_DIR/web"
RELEASES_DIR="$APP_DIR/releases"
KEEP=3
QUARTO="${QUARTO:-$APP_DIR/.tools/quarto/bin/quarto}"
LOG="$APP_DIR/logs/deploy.log"
# The health check uses the public name, not loopback. The nft table `inet cfedge`
# drops tcp 80/443 from sources outside the Cloudflare ranges, including 127.0.0.1.
# A loopback curl always times out (code 000) and is not a valid signal.
# The public name takes the real path: Cloudflare -> AOP -> Caddy -> web.
HEALTH_URL="${BLOODID_HEALTH_URL:-https://blood.qouver.com/}"

mkdir -p "$APP_DIR/logs" "$RELEASES_DIR"

log() { printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" | tee -a "$LOG"; }
die() { log "ERROR: $*"; exit 1; }

# Retention: keep the $KEEP newest releases, and never delete the active release.
cleanup_releases() {
  local active
  active="$(readlink -f "$WEB_LINK" 2>/dev/null || true)"
  ls -1dt "$RELEASES_DIR"/*/ 2>/dev/null | tail -n +"$((KEEP + 1))" | while read -r old; do
    [ "$(readlink -f "$old")" = "$active" ] && continue
    log "==> remove old release: $old"
    rm -rf "$old"
  done
}

# CI gate: the webhook arrives together with GitHub Actions, so the deploy waits for the
# `Gate` check on the commit it will publish. Fail-closed: red CI, no check, or timeout
# leaves the old site live.
GATE_TIMEOUT="${BLOODID_GATE_TIMEOUT:-1200}" # seconds
GATE_POLL="${BLOODID_GATE_POLL:-30}"          # seconds

wait_for_gate() {
  local sha="$1" limit state auth=()
  command -v python3 >/dev/null 2>&1 || die "python3 is missing: cannot read CI status"
  [ -n "${BLOODID_GITHUB_TOKEN:-}" ] && auth=(-H "Authorization: Bearer $BLOODID_GITHUB_TOKEN")
  limit=$(( $(date +%s) + GATE_TIMEOUT ))
  while :; do
    state=$(curl -fsS --max-time 15 "${auth[@]}" \
      -H 'Accept: application/vnd.github+json' \
      "https://api.github.com/repos/nferdazel/blood-id/commits/$sha/check-runs" 2>/dev/null \
      | python3 -c '
import json, sys
sha = sys.argv[1]
try:
    data = json.load(sys.stdin)
except Exception:
    print("unavailable")
    sys.exit()
runs = [r for r in data.get("check_runs", [])
        if r.get("name") == "Gate" and r.get("head_sha") == sha]
if not runs:
    print("pending")
elif any(r.get("status") != "completed" for r in runs):
    print("pending")
elif any(r.get("conclusion") == "success" for r in runs):
    print("success")
else:
    print(runs[-1].get("conclusion") or "failure")
' "$sha" 2>/dev/null) || state="unavailable"

    case "$state" in
      success)
        log "==> CI Gate passed for $sha"
        return 0
        ;;
      pending | unavailable)
        if [ "$(date +%s)" -ge "$limit" ]; then
          die "CI Gate did not pass for $sha after ${GATE_TIMEOUT}s: deploy cancelled"
        fi
        log "==> waiting for CI Gate for $sha ($state)"
        sleep "$GATE_POLL"
        ;;
      *)
        die "CI Gate has status '$state' for $sha: deploy cancelled"
        ;;
    esac
  done
}

# 1. Fail-closed ref guard. Main only.
if [ "$REF" != "refs/heads/main" ]; then
  log "Deploy ignored: ref '$REF' is not refs/heads/main"
  exit 0
fi

# 2. Lock: two concurrent deploys would overwrite each other's swap.
exec 9>/tmp/deploy-bloodid.lock
if ! flock -w 1200 9; then
  log "Another deploy is in progress. Exiting."
  exit 1
fi

[ -x "$QUARTO" ] || die "Quarto is missing at $QUARTO"

# 3. Sync the repo, and survive a force-push.
cd "$MONO_DIR" || die "monorepo is missing at $MONO_DIR"
git fetch --prune origin main
git reset --hard origin/main
REV="$(git rev-parse --short HEAD)"
log "==> content at $REV"

# Only a commit that passed the `Gate` check in GitHub Actions may render.
# The manual override is for emergencies only, and it is written to the log.
if [ "${BLOODID_SKIP_GATE:-0}" = "1" ]; then
  log "WARN: BLOODID_SKIP_GATE=1, CI check skipped (manual deploy)"
else
  wait_for_gate "$(git rev-parse HEAD)"
fi

# 4. Render both languages into public/, then build the PDFs.
# build-site.sh removes public/, so the PDF step must run after it.
QUARTO="$QUARTO" bash tools/build-site.sh 2>&1 | tee -a "$LOG" || die "site render failed"
[ -f "public/index.html" ] || die "render output has no index.html"
QUARTO="$QUARTO" bash tools/build-pdf.sh 2>&1 | tee -a "$LOG" || die "PDF build failed"

# 5. Install into a release directory, then swap the symlink.
NEW="$RELEASES_DIR/$REV"
rm -rf "$NEW"
mkdir -p "$NEW"
rsync -a --delete public/ "$NEW/"
restorecon -RF "$NEW" 2>/dev/null || log "WARN: restorecon skipped (not root?)"

if [ -L "$WEB_LINK" ]; then
  PREVIOUS="$(readlink -f "$WEB_LINK")"
  ln -sfn "$PREVIOUS" "$APP_DIR/.previous"
fi
ln -sfn "$NEW" "$WEB_LINK"
log "==> web symlink -> $NEW"

# 6. Health check: Caddy routing plus release content on disk, with retries.
# On failure, restore the old symlink.
healthy=0
for i in 1 2 3 4 5; do
  code=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 10 \
           "$HEALTH_URL" || echo "000")
  if { [ "$code" = "200" ] || [ "$code" = "308" ]; } \
      && grep -q "Blood: A Pinned Guide" "$NEW/index.html" \
      && grep -q "Blood: A Pinned Guide" "$NEW/en/index.html"; then
    healthy=1
    break
  fi
  log "health check attempt $i failed (HTTP $code), retry in 2 seconds"
  sleep 2
done

if [ "$healthy" -ne 1 ]; then
  code=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 10 "$HEALTH_URL" || echo "000")
  log "Health check FAILED at $HEALTH_URL (code $code)"
  if [ -e "$APP_DIR/.previous" ]; then
    ln -sfn "$(readlink -f "$APP_DIR/.previous")" "$WEB_LINK"
    log "Rollback: web symlink restored"
  fi
  cleanup_releases
  exit 1
fi
log "==> health check passed"

# 7. Retention.
cleanup_releases

# 8. Self-update: this script lives in the repo, so copy the newest copy for the next deploy.
if [ -f "$MONO_DIR/ops/scripts/deploy-static.sh" ] && ! cmp -s "$MONO_DIR/ops/scripts/deploy-static.sh" "$APP_DIR/scripts/deploy-static.sh"; then
  install -m 755 "$MONO_DIR/ops/scripts/deploy-static.sh" "$APP_DIR/scripts/deploy-static.sh"
  log "==> deploy script updated from the repo"
fi

printf '%s\n' "$REV" >"$APP_DIR/.deployed_rev"
log "==> complete: $REV"
