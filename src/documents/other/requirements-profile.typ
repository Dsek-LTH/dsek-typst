#import "../plain-document.typ": plain-document
#import "../../lib/_mod.typ": schemas as s
#import "../../lib/_mod.typ": *
#import "../../lib/utils/date.typ": format-date-abbreviated

#let requirements-schema = (
  z.array(
    s.nonempty-content("requirement must not be empty"),
    // we want the error message to refer to missing arrays, not to the string requirements
    pre-transform: (self, it) => if it == none { none } else { z.coerce.array(self, it) },
  )
    + (default: none)
)

#let merits-schema = z.array(
  s.nonempty-content("merit must not be empty"),
  pre-transform: z.coerce.array,
)

#let mandate-schema = z.dictionary((
  from: z.date(),
  to: z.date(),
))

/// Creates a requirements profile (kravprofil) for an elected position.
///
/// #set raw(lang: "typst")
/// Apply with `#show: kravprofil.with(..)` or `#show: requirements-profile.with(..)`.
///
/// === Notes
/// - A mandate-period row is rendered first, then the body as a preamble, and finally the requirements and merits as a two-column bullet list.
/// - The mandate period defaults to the full calendar year of `year` (Jan 1 – Dec 31) when `mandate` is left at its default `auto`.
///
/// === Example
/// ```typst
/// #import "@preview/dsek:0.1.0": *
///
/// #show: kravprofil.with(
///   position: "Ordförande"
///   requirements: (
///     "Godkänd i B2",
///   ),
///   merits: (
///     "Erfarenhet av projektledning",
///     "Tidigare ordföranderoll i studentförening",
///   ),
///   year: 2025,
///   mandate: (
///     // set to `auto` or omit for default of jan 1 – dec 31
///     from: date(1, 7, 2026),
///     to: date(30, 6, 2027),
///   ),
/// )
///
/// Ordförande leder sektionens styrelse och representerar sektionen utåt.
/// ```
///
/// - position (str, content): The position title, e.g. `"Vice ordförande"` or `strings.medalj.mdlm`.
/// - requirements (array): Mandatory requirements (strings or content).
/// - merits (array): Meritorious qualifications.
/// - mandate (dictionary, auto): Mandate period as `(from: datetime, to: datetime)`.
///                               Set to `auto` to use the full calendar year given by `year`.
/// - year (int): Calendar year used when `mandate: auto`.
/// - lang (str): The language of the document (same format as `text.lang`).
///               Only "sv" and "en" are supported.
/// - date (datetime): The date at which the document was written.
/// - body (content): The body of the document.
///
/// -> content
#let requirements-profile(
  position: none,
  requirements: none,
  merits: none,
  mandate: auto,
  year: datetime.today().year(),
  lang: "sv",
  date: datetime.today(),
  body,
) = {
  position = z.parse(position, z.content(), scope: ("position",))
  requirements = z.parse(requirements, requirements-schema, scope: ("requirements",))
  merits = z.parse(merits, merits-schema, scope: ("merits",))
  year = z.parse(year, z.integer(), scope: ("year",))

  let default-start = datetime(day: 1, month: 1, year: year)
  let default-stop = datetime(day: 31, month: 12, year: year)
  if mandate == auto { mandate = (from: default-start, to: default-stop) }
  mandate = z.parse(mandate, mandate-schema, ctx: z.z-ctx(strict: true), scope: ("mandate",))

  let req-profile-name = translate("Kravprofil", "Requirements profile")
  show: plain-document.with(
    title: [#req-profile-name: #position],
    doc-type: req-profile-name,
    lang: lang,
    date: date,
  )

  let from = context format-date-abbreviated(mandate.from)
  let to = context format-date-abbreviated(mandate.to)
  grid(
    columns: 2,
    column-gutter: 1em,
    stroke: none,
    [*#translate("Mandatperiod", "Mandate"):*], [#from -- #to],
  )

  body

  set heading(numbering: none)
  set par(justify: false)

  let requirements-heading = translate([== Krav], [== Requirements])
  let merits-heading = if merits.len() > 0 { translate([== Meriterande], [== Merits]) }

  table(
    columns: (1fr, 1fr),
    row-gutter: 0.5em,
    stroke: none,
    requirements-heading, merits-heading,
    [#for r in requirements [- #r]], [#for m in merits [- #m]],
  )
}

/// Swedish binding for `requirements-profile`
#let kravprofil = requirements-profile
