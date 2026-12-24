#!/usr/bin/env bash
# setup-vps.sh: one-time setup for blood.qouver.com. Must run as root
# (`sudo bash setup-vps.sh`). Idempotent: safe to run twice.
#
# What it does:
#   1. SELinux label for /srv/qouver/apps/blood-id
#   2. add the Caddy block (when absent), with a dated backup
#   3. validate and restart Caddy
#
# It does not touch the firewall, DNS, or other configuration.
set -euo pipefail

APP="${BLOODID_APP_DIR:-/srv/qouver/apps/blood-id}"
BLOCK="$APP/Caddyfile.blood-id.block"
CADDY="${BLOODID_CADDYFILE:-/etc/caddy/Caddyfile}"

[ "$(id -u)" -eq 0 ] || { echo "must be root"; exit 1; }
[ -f "$BLOCK" ] || { echo "Caddy block is missing: $BLOCK"; exit 1; }

echo "==> 1/3 SELinux label"
if semanage fcontext -l | grep -q '^/srv/qouver/apps/blood-id'; then
  echo "    fcontext rule already exists"
else
  semanage fcontext -a -t httpd_sys_content_t '/srv/qouver/apps/blood-id(/.*)?'
  echo "    fcontext rule added"
fi
restorecon -RF "$APP"
echo "    label now: $(ls -Zd "$APP/web" | awk '{print $1}')"

echo "==> 2/3 Caddy block"
if grep -q '^blood\.qouver\.com {' "$CADDY"; then
  echo "    block already exists, not changed"
else
  BAK="$CADDY.bak-$(date +%F-%H%M%S)"
  cp -a "$CADDY" "$BAK"
  echo "    backup: $BAK"
  # Make sure the old file ends with a newline before appending.
  [ -n "$(tail -c 1 "$CADDY")" ] && printf '\n' >>"$CADDY"
  cat "$BLOCK" >>"$CADDY"
  echo "    block added"
fi

echo "==> 3/3 validate and apply"
if ! caddy validate --config "$CADDY" --adapter caddyfile >/tmp/caddy-validate.log 2>&1; then
  echo "    VALIDATION FAILED. Configuration NOT applied."
  tail -20 /tmp/caddy-validate.log
  exit 1
fi
# This Caddyfile uses `admin off` (audit H-5), so `caddy reload` is not possible:
# there is no admin endpoint to send a config to. A short restart (~1 second)
# takes every other site down briefly. Do not switch to reload without enabling admin.
systemctl restart caddy
sleep 2
systemctl is-active --quiet caddy || { echo "    caddy is not active after restart"; exit 1; }
echo "    caddy restarted"

echo "==> done. Test from outside: curl -sI https://blood.qouver.com | head -3"
