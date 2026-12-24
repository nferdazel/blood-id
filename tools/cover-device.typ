// Cover device from OUTLINE.md E2, option A.
// One hairline tick per character of the pin commit
// 37743b769c9addf5c6ed0357caede6d6e8979992, the seventh tick taller in the
// accent colour, and the short hash 37743b7 beneath. Drawn on page 1 only,
// above the title block. Colours follow DESIGN.md.
#let blood-cover-device() = context {
  if counter(page).get().first() == 1 {
    let ticks = ()
    for i in range(40) {
      let accent = i == 6
      let h = if accent { 14pt } else { 7pt }
      let c = if accent { rgb("#1f3a5f") } else { rgb("#d8d3c6") }
      ticks.push(box(height: 14pt, align(bottom, rect(width: 0.75pt, height: h, fill: c))))
    }
    place(top + center, dy: 70mm, block[
      #set par(justify: false)
      #stack(dir: ltr, spacing: 3.2pt, ..ticks)
      #v(5pt)
      #align(center, text(fill: rgb("#4a4e55"), size: 8pt)[37743b7])
    ])
  }
}
#set page(background: blood-cover-device())
