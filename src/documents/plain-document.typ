#import "../lib/_mod.typ": schemas as s
#import "../lib/_mod.typ": *
#import "../lib/utils/date.typ": format-date

//   ▄▄▄▄ ▄▄▄▄▄▄ ▄▄ ▄▄ ▄▄    ▄▄ ▄▄  ▄▄  ▄▄▄▄
//  ███▄▄   ██   ▀███▀ ██    ██ ███▄██ ██ ▄▄
//  ▄▄██▀   ██     █   ██▄▄▄ ██ ██ ▀██ ▀███▀

#let serif = "Domitian"
#let sans-serif = "TeX Gyre Heros"

#let page-content-width = 160mm
#let page-content-height = 230mm

#let a4-width = 21cm
#let a4-height = calc.sqrt(2) * a4-width

#let header-height = 16mm
#let header-padding = 15mm

#let horizontal-margin = (a4-width - page-content-width) / 2

// TODO: Investigate how this works in the current LaTeX templates.
#let top-margin-excluding-header = 15mm
// In typst, headers are put in the margin.
#let top-margin = top-margin-excluding-header + header-height + header-padding
#let bottom-margin = a4-height - top-margin - page-content-height

#let dark-råsa = rgb("#EA028C")

//  ▄▄ ▄▄ ▄▄▄▄▄ ▄▄    ▄▄▄▄  ▄▄▄▄▄ ▄▄▄▄   ▄▄▄▄
//  ██▄██ ██▄▄  ██    ██▄█▀ ██▄▄  ██▄█▄ ███▄▄
//  ██ ██ ██▄▄▄ ██▄▄▄ ██    ██▄▄▄ ██ ██ ▄▄██▀

#let guild-name = context translate-str("D-sektionen inom TLTH", "The D-guild within TLTH")

#let header(doc-type, meeting, date) = context pad(
  bottom: header-padding,
  box(height: header-height)[
    #set align(horizon)
    #set text(size: 10pt)
    #stack(
      dir: ltr,
      box(width: 18mm, graphics.dsek-logo),
      box(width: 82mm)[
        #show: smallcaps
        #text(size: 11pt, guild-name) \
        #doc-type
      ],
      box(width: 60mm)[
        #set align(right)
        #meeting \
        #format-date(date)
      ],
    )
  ],
)

#let footer() = context {
  set align(center)
  set text(number-type: "lining")

  let current_page = counter(page).get().at(0)
  let last = counter(page).final().at(0)
  let last_page = link(
    (page: last, x: 0mm, y: 0mm),
    text(fill: dark-råsa, str(last)),
  )

  v(2em)
  line(length: 100%, stroke: 0.4pt)
  v(-1em)
  [#current_page (#last_page)]
}

#let build-cover-page(cfg, date) = page[
  // might as well make it fancy, yknow
  #let defaults = (
    title: context document.title,
    subtitle: context translate-str("D-sektionen inom TLTH", "The D-guild within TLTH"),
    footer: [#translate("Organisationsnummer", "Company registration number"): 845003-2878],
  )

  #place(bottom + right, dy: 125pt, dx: 125pt)[
    #box(scale(150%, graphics.dsek-logo))
  ]
  #context rect(
    width: page.width + 2pt,
    height: page.height + 1pt,
    fill: rgb(255, 255, 255, 245),
  )
  #place(top + left)[
    #box(height: 10em, graphics.dsek-logo-color)
  ]
  #place(horizon, dy: -15em)[
    #set text(weight: "bold", font: "TeX Gyre Heros", number-type: "lining")
    #text(size: 2em, cfg.at("title", default: defaults.title)) \

    #text(size: 1.5em, cfg.at("subtitle", default: defaults.subtitle))
  ]
  #place(dy: -2em, bottom, text(size: 13pt, weight: "bold", font: serif)[
    #cfg.at("footer", default: defaults.footer)
  ])
  #place(bottom, text(size: 13pt, font: serif)[
    #context format-date(date)
  ])
]

//  ▄▄▄▄▄▄ ▄▄▄▄▄ ▄▄   ▄▄ ▄▄▄▄  ▄▄     ▄▄▄ ▄▄▄▄▄▄ ▄▄▄▄▄
//    ██   ██▄▄  ██▀▄▀██ ██▄█▀ ██    ██▀██  ██   ██▄▄
//    ██   ██▄▄▄ ██   ██ ██    ██▄▄▄ ██▀██  ██   ██▄▄▄

/// Base document wrapper that applies the guild document styling.
///
/// All document-type functions in this library apply `plain-document` internally.
/// Use this template directly only when no specialised document type fits.
///
/// Sets up page geometry, header/footer, fonts (Domitian serif body, TeX Gyre
/// Heros sans-serif headings), heading numbering, link colours, and the
/// resolution list formatter. Renders `title` as a styled document title above
/// the content.
///
/// - title (str, content): The title of the document.
/// - doc-type (str): Document "type" label, shown in the page header.
/// - meeting (str, content): The meeting for which the document was written, e.g. `"HTM1"`.
/// - lang (str): The language of the document (same format as `text.lang`).
///               Only "sv" and "en" are supported.
/// - date (datetime): The date at which the document was written.
/// - cover-page (bool, dictionary): Whether to render the title on a separate cover page instead of a heading.
///                                  Use `true` for default, or override specific values using `(title: content, subtitle: content, footer: content)`
/// - body (content): The body of the document.
///
/// -> content
#let plain-document(
  title: none,
  doc-type: none,
  meeting: none,
  lang: "sv",
  date: datetime.today(),
  cover-page: false,
  body,
) = {
  title = z.parse(title, z.content(), scope: ("title",))
  meeting = z.parse(meeting, z.content(optional: true), scope: ("meeting",))
  doc-type = z.parse(doc-type, z.content(), scope: ("doc-type",))
  lang = z.parse(lang, s.lang(), scope: ("lang",))
  date = z.parse(date, z.date(), scope: ("date",))
  cover-page = z.parse(
    cover-page,
    s.cover-page-schema,
    ctx: s.cover-page-ctx,
    scope: ("cover-page",),
  )

  set document(
    title: title,
    date: date,
  )

  // show: apply-graphics(symbol-map)

  show std.title: set text(
    font: sans-serif,
    weight: "bold",
    size: 15pt,
    number-type: "lining",
  )

  // TODO: Investigate spacing between numbering and heading text as well as heading text and paragraph.
  show heading: set text(font: sans-serif, weight: "bold", number-type: "lining")

  set heading(numbering: "1.1  ")
  show heading.where(level: 1): set text(size: 14pt)
  show heading.where(level: 2): set text(size: 12pt)
  show heading.where(level: 3): set text(size: 11pt)

  // somewhere between old and new spacing, guesstimated
  show heading: set block(above: 2em, below: 1em)

  show footnote: set text(font: serif, size: 9pt)

  show figure.caption: set text(font: serif, size: 9pt, style: "italic")

  show link: set text(dark-råsa)

  set quote(block: true, quotes: true)
  show quote: set par(justify: false)

  show list: resolutions
  show ref: enhanced-ref

  show outline: set text(font: serif)
  set outline.entry(fill: box(repeat([.], gap: 0.50em, justify: true), inset: (left: 0.5em, right: 1em)))

  let oe = outline.entry.where(level: 1)
  show oe: set block(above: 1.4em)
  show oe: set text(weight: "bold")
  show oe: set outline.entry(fill: none)

  // TODO: Pick and set a monospace font for code-esque excerpts.
  set text(lang: lang, font: serif, size: 11pt, number-type: "old-style")

  let paragraph-spacing = 1.2em

  set par(
    spacing: paragraph-spacing,
    leading: 0.55em,
    justify: true,
  )

  if cover-page.enabled {
    build-cover-page(cover-page, date)
  }

  set page(
    header: header(doc-type, meeting, date),
    footer: footer(),
    header-ascent: 0%,
    footer-descent: 0%,
    margin: (x: horizontal-margin, top: top-margin, bottom: bottom-margin),
  )

  if cover-page.enabled {
    page(outline(depth: 2))
  }

  set list(spacing: paragraph-spacing, indent: 1em)
  set enum(spacing: paragraph-spacing, indent: 1em)
  set terms(spacing: paragraph-spacing)

  if not cover-page.enabled {
    std.title()
    v(1em)
  }

  body
}

/// Swedish binding for plain-document
#let dokument = plain-document
