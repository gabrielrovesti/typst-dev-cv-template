// ─────────────────────────────────────────────────────────────
//  template.typ: how the CV looks. What it says is in content.typ.
//
//  The CV always fits ONE page. White space comes first: the text is
//  set at the largest size that still leaves comfortable gaps. Only when
//  the text is already at its smallest do the gaps start to shrink.
// ─────────────────────────────────────────────────────────────

// ── Things you may want to change ────────────────────────────
#let theme = (
  font: "Libertinus Serif", // ships with Typst, nothing to install
  accent: rgb("#1a4a8a"),
  ink: rgb("#1c2430"),
  muted: rgb("#535b6a"),
  panel: rgb("#f0f4fa"), // sidebar background
  tag: rgb("#dbe6f5"), // skill tag background
  line: rgb("#b9cbe4"), // timeline

  margin: (left: 9mm, right: 13mm, y: 13mm),
  sidebar-width: 50mm, // text width, without the padding around it
  sidebar-pad: 7mm, // tinted space to the right of the sidebar text
  gutter: 9mm, // white space between the panel and the main column

  max-size: 10.2pt, // text is never larger than this
  min-size: 9pt, // never smaller: below this, compilation stops
  // Extra space between items, in text sizes: what we aim for, and the most.
  comfortable-air: 0.4,
  max-air: 1.1,
)

// Words the template itself writes. Add your language here.
#let words = (
  present: (en: "Present", it: "Oggi"),
)

// Contact icons: Feather (feathericons.com), MIT license.
#let icons = (
  mail: `<path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/>`,
  phone: `<path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/>`,
  place: `<path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/>`,
  web: `<circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/>`,
  github: `<path d="M9 19c-5 1.5-5-2.5-7-3m14 6v-3.87a3.37 3.37 0 0 0-.94-2.61c3.14-.35 6.44-1.54 6.44-7A5.44 5.44 0 0 0 20 4.77 5.07 5.07 0 0 0 19.91 1S18.73.65 16 2.48a13.38 13.38 0 0 0-7 0C6.27.65 5.09 1 5.09 1A5.07 5.07 0 0 0 5 4.77a5.44 5.44 0 0 0-1.5 3.78c0 5.42 3.3 6.61 6.44 7A3.37 3.37 0 0 0 9 18.13V22"/>`,
  linkedin: `<path d="M16 8a6 6 0 0 1 6 6v7h-4v-7a2 2 0 0 0-2-2 2 2 0 0 0-2 2v7h-4v-7a6 6 0 0 1 6-6z"/><rect x="2" y="9" width="4" height="12"/><circle cx="4" cy="4" r="2"/>`,
)

// ── Helpers ──────────────────────────────────────────────────

// Pick the right language. Plain values are shared by all languages.
#let tr(value, lang) = {
  if type(value) != dictionary { return value }
  if lang not in value {
    panic("Missing '" + lang + "' translation for: " + repr(value))
  }
  value.at(lang)
}

// Items with `hide: true` stay in content.typ but are not printed.
#let visible(items) = items.filter(i => type(i) != dictionary or not i.at("hide", default: false))

#let linked(body, url) = if url == none { body } else { link(url, body) }

#let stacked(above, body) = block(above: above, below: 0pt, width: 100%, body)

#let icon(name, u) = {
  if name not in icons {
    panic("Unknown icon '" + name + "'. Available: " + icons.keys().join(", "))
  }
  let svg = (
    "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\""
      + theme.accent.to-hex()
      + "\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\">"
      + icons.at(name).text
      + "</svg>"
  )
  pdf.artifact(image(bytes(svg), format: "svg", height: 0.95 * u))
}

// ── Building blocks ──────────────────────────────────────────
// `u` is the base text size, `air` the extra space a column has
// to spare above each of its items.

#let tag(body, u) = box(
  fill: theme.tag,
  radius: 0.22 * u,
  inset: (x: 0.42 * u, y: 0pt),
  outset: (y: 0.24 * u),
  text(size: 0.88 * u, fill: theme.accent, body),
)

#let bullets(items, u) = list(
  marker: text(fill: theme.accent, sym.bullet),
  indent: 0pt,
  body-indent: 0.5 * u,
  spacing: 0.72 * u,
  ..items,
)

// Left text wraps, right text (dates) never does.
#let split-line(left, right) = grid(
  columns: (1fr, auto),
  column-gutter: 1em,
  left, text(fill: theme.muted, right),
)

// Jobs and degrees, joined by a thin timeline.
#let timeline(items, lang, u, air) = {
  let indent = 1.35 * u
  let dot = 0.27 * u
  for (i, e) in items.enumerate() {
    let last = i == items.len() - 1
    let get(key) = tr(e.at(key, default: none), lang)
    let end = if e.at("to", default: none) == none { tr(words.present, lang) } else { e.to }
    let body = {
      block(above: 0pt, below: 0.6 * u, split-line(
        heading(level: 2, linked(get("title"), e.at("url", default: none))),
        if "from" in e [#e.from – #end],
      ))
      if get("org") != none {
        block(above: 0pt, below: 0.72 * u, text(fill: theme.accent, get("org")))
      }
      if get("text") != none { block(above: 0pt, below: 0pt, get("text")) }
      let points = visible(e.at("bullets", default: ())).map(b => tr(b, lang))
      if points.len() > 0 { block(above: 0pt, below: 0pt, bullets(points, u)) }
    }
    // The left border is the line; it stops at the last item's dot.
    stacked(0pt, pad(left: dot, block(
      above: 0pt,
      below: 0pt,
      width: 100%,
      inset: (left: indent - dot, bottom: if last { 0pt } else { 1.25 * u + air }),
      outset: (top: -0.3 * u, bottom: 0.3 * u),
      stroke: if last { none } else { (left: 0.8pt + theme.line) },
      {
        pdf.artifact(place(top + left, dx: -indent, dy: 0.1 * u, circle(radius: dot, fill: theme.accent)))
        body
      },
    )))
  }
}

// Projects sit side by side as small cards, two per row.
#let cards(items, lang, u, air) = grid(
  columns: (1fr, 1fr),
  column-gutter: 2 * u,
  row-gutter: 1.3 * u + air,
  ..items.map(p => {
    block(above: 0pt, below: 0.62 * u, heading(level: 2, linked(tr(p.title, lang), p.at("url", default: none))))
    block(above: 0pt, below: 0.62 * u, text(fill: theme.accent, size: 0.94 * u, tr(p.tech, lang)))
    block(above: 0pt, below: 0pt, tr(p.text, lang))
  })
)

// One line per topic: a bold label, then text. Links are coloured.
#let rows(items, lang, u, air) = {
  show link: set text(fill: theme.accent)
  grid(
    columns: (auto, 1fr),
    column-gutter: 1.2 * u,
    row-gutter: 0.8 * u,
    ..items.map(r => (strong(tr(r.label, lang)), tr(r.text, lang))).flatten()
  )
}

// Sidebar items, told apart by the fields they have:
//   icon, text      contact line            label, tags    group of skills
//   title, note     bold line, note below   left, right    two aligned columns
//   anything else   a plain line
#let sidebar-item(item, lang, u) = {
  let get(key) = tr(item.at(key), lang)
  if type(item) != dictionary { item }
  else if "icon" in item {
    grid(
      columns: (1.5 * u, 1fr),
      align: horizon,
      icon(item.icon, u), linked(get("text"), item.at("url", default: none)),
    )
  } else if "tags" in item {
    block(above: 0pt, below: 0.72 * u, strong(get("label")))
    set par(leading: 0.95 * u)
    block(above: 0pt, below: 0.2 * u, get("tags").map(t => tag(t, u)).join([ ]))
  } else if "title" in item {
    strong(linked(get("title"), item.at("url", default: none)))
    if "note" in item {
      linebreak()
      text(fill: theme.muted, get("note"))
    }
  } else if "left" in item { split-line(get("left"), get("right")) }
  else if "text" in item { get("text") }
  else { tr(item, lang) }
}

#let item-gap(item, previous) = {
  if type(previous) == dictionary and "tags" in previous { 1.05 }
  else if type(item) != dictionary { 0.75 }
  else if "tags" in item { 1.05 }
  else if "left" in item { 0.62 }
  else { 0.75 }
}

#let sidebar-section(s, lang, u, air) = {
  heading(level: 1, tr(s.title, lang))
  let items = visible(s.items)
  for (i, item) in items.enumerate() {
    stacked(if i == 0 { 0.85 * u } else { item-gap(item, items.at(i - 1)) * u + air }, sidebar-item(item, lang, u))
  }
}

#let main-section(s, lang, u, air) = {
  heading(level: 1, tr(s.title, lang))
  let items = visible(s.items)
  let styles = (timeline: timeline, cards: cards, rows: rows)
  let style = s.at("style", default: "timeline")
  if style not in styles {
    panic("Unknown style '" + style + "'. Available: " + styles.keys().join(", "))
  }
  stacked(0.95 * u, styles.at(style)(items, lang, u, air))
}

// A column: sections one after the other.
#let column(sections, draw, lang, u, air) = {
  for (i, s) in visible(sections).enumerate() {
    stacked(if i == 0 { 0pt } else { 1.6 * u + 1.3 * air }, draw(s, lang, u, air))
  }
}

// How many times `air` is used in a column.
#let gaps(sections, rows) = {
  let shown = visible(sections)
  let inside = shown.map(s => calc.max(0, rows(s) - 1)).sum(default: 0)
  calc.max(1, inside + 1.3 * (shown.len() - 1))
}
#let main-rows(s) = {
  let n = visible(s.items).len()
  let style = s.at("style", default: "timeline")
  if style == "cards" { calc.ceil(n / 2) } else if style == "rows" { 1 } else { n }
}
#let sidebar-rows(s) = visible(s.items).len()

#let intro(person, lang, u) = {
  stacked(0pt, title(person.name))
  stacked(0.95 * u, text(size: 1.2 * u, fill: theme.muted, tr(person.headline, lang)))
  if person.at("summary", default: none) != none {
    stacked(1.15 * u, tr(person.summary, lang))
  }
}

// ── The document ─────────────────────────────────────────────

#let cv(content, lang: "en") = {
  let person = content.person
  set document(
    title: person.name + " – Curriculum Vitae",
    author: person.name,
    description: tr(person.headline, lang),
  )
  let panel-width = theme.margin.left + theme.sidebar-width + theme.sidebar-pad
  set page(
    paper: "a4",
    margin: theme.margin,
    background: place(top + left, rect(width: panel-width, height: 100%, fill: theme.panel)),
  )
  // Ligatures off: some CV parsers read "fi" as a single unknown character.
  set text(font: theme.font, fill: theme.ink, lang: lang, ligatures: false, hyphenate: false)

  // Everything scales with `u`.
  let styled(u, body) = {
    set text(size: u)
    set par(leading: 0.58 * u, spacing: 0.7 * u, justify: false)
    show title: it => block(above: 0pt, below: 0pt, text(
      size: 2.7 * u,
      weight: "bold",
      fill: theme.accent,
      it.body,
    ))
    show heading.where(level: 1): it => block(above: 0pt, below: 0pt, width: 100%, {
      text(size: 1.08 * u, weight: "bold", fill: theme.accent, tracking: 0.06em, upper(it.body))
      v(0.42 * u, weak: true)
      pdf.artifact(line(length: 100%, stroke: 0.7pt + theme.accent))
    })
    show heading.where(level: 2): it => block(above: 0pt, below: 0pt, text(
      size: 1.08 * u,
      weight: "bold",
      it.body,
    ))
    body
  }

  let first-gap(u) = 2.2 * u // below the summary and below the contacts
  let head(u) = styled(u, intro(person, lang, u))
  let contact(u) = styled(u, sidebar-section(content.contact, lang, u, 0pt))
  let main(u, air: 0pt) = styled(u, column(content.main, main-section, lang, u, air))
  let side(u, air: 0pt) = styled(u, column(content.sidebar, sidebar-section, lang, u, air))

  layout(size => {
    let main-x = theme.sidebar-width + theme.sidebar-pad + theme.gutter
    let main-width = size.width - main-x
    let measured(u) = {
      let of(width, body) = measure(width: width, body).height
      let top-main = of(main-width, head(u)) + first-gap(u)
      let top-side = of(theme.sidebar-width, contact(u)) + first-gap(u)
      (
        top-main: top-main,
        top-side: top-side,
        main-left: size.height - top-main - of(main-width, main(u)),
        side-left: size.height - top-side - of(theme.sidebar-width, side(u)),
      )
    }
    let main-gaps = gaps(content.main, main-rows)
    let side-gaps = gaps(content.sidebar, sidebar-rows)
    let fits(u, air: 0) = {
      let m = measured(u)
      m.main-left >= air * u * main-gaps and m.side-left >= air * u * side-gaps
    }
    let comfortable(u) = fits(u, air: theme.comfortable-air)

    // Too much content even at the smallest size: say so, and say where.
    if not fits(theme.min-size) {
      let m = measured(theme.min-size)
      let over(left) = str(calc.max(0, calc.round(-left.mm(), digits: 1))) + " mm"
      panic(
        "CV (" + lang + ") does not fit on one page. Too long by: main column "
          + over(m.main-left) + ", sidebar " + over(m.side-left)
          + ". Shorten something in content.typ or set `hide: true` on an item (one line is about 5 mm).",
      )
    }

    // Largest comfortable size, by bisection. Ends at min-size if none is.
    let (lo, hi) = (theme.min-size, theme.max-size)
    if comfortable(hi) { lo = hi } else {
      for _ in range(8) {
        let mid = (lo + hi) / 2
        if comfortable(mid) { lo = mid } else { hi = mid }
      }
    }

    let m = measured(lo)
    let air(left, n) = calc.min(left / n, theme.max-air * lo)
    let at(x, y, width, body) = place(top + left, dx: x, dy: y, block(width: width, body))

    // Reading order for parsers and screen readers:
    // name, contacts, experience, then the rest of the sidebar.
    at(main-x, 0pt, main-width, head(lo))
    at(0pt, 0pt, theme.sidebar-width, contact(lo))
    at(main-x, m.top-main, main-width, main(lo, air: air(m.main-left, main-gaps)))
    at(0pt, m.top-side, theme.sidebar-width, side(lo, air: air(m.side-left, side-gaps)))
  })
}
