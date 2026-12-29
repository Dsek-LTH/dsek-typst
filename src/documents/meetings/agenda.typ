#import "../plain-document.typ": plain-document
#import "../../lib/_mod.typ": schemas as s
#import "../../lib/_mod.typ": *

/// Creates an agenda (föredragningslista) document.
///
/// #set raw(lang: "typst")
/// Apply with `#show: föredragningslista.with(..)` or `#show: agenda.with(..)`.
///
/// === Notes
/// - The title automatically reflects the meeting type based on the meeting
///   name. For example, "S03" automatically becomes "Styrelsemöte S03" / "Board
///   meeting S03", and "HTM1" becomes "Höstterminsmöte 1" / "Guild Autumn
///   Assembly 1". This behaviour can be overriden using the `meeting-type` parameter.
/// - The body should include a numbered list using bracket syntax: `- [Action] Item name`.
///   The action label (e.g. `Beslut`, `Information`) goes inside the brackets; leave the
///   brackets empty for no action (e.g. for OFMÖ / OFMA).
///   If any item does not begin with brackets, the whole list is left unformatted (no error).
/// - Links attached to an item (using `+ #link("link.com")` in a sublist to an item)
///   are collected into the Annex / Bilaga column and numbered in order of appearance.
///   Referring to the same link more than once gives it the same number. A link written
///   with a custom label (display text different from the URL) is shown as-is and is not numbered.
///
/// === Example
/// ```typst
/// #import "@preview/dsek:0.1.0": *
///
/// #show: föredragningslista.with(
///   meeting: "HTM1",
///   time: date(15, 3, 2026, time: (17, 15)),
///   authors: (
///     (name: "Truls Teknolog", position: "Talman"),
///   ),
/// )
///
/// - [] TFMÖ                                  // [] = no action label
/// - [Sång] Sektionshymn
///   + #link("https://dsek.se/hymn")[Text]    // link shown in Annex / Bilaga column with label "Text"
/// - [Beslut] Val av justerare
/// - [Information] Ekonomisk status
///   + #link("https://dsek.se/rambudget")     // numbered: 1
///   + #link("https://dsek.se/detaljbudget")  // numbered: 2
/// - [Beslut] Motion: Jag tycker sektionen borde ha Financial Times
///   + #link("https://dsek.se/rambudget")     // numbered: 1 (same link)
/// - [] TFMA
/// ```
///
/// - meeting (str, content): The meeting which the agenda outlines, e.g. `"HTM1"`.
/// - time (datetime): Meeting date and time. Use `date()`, e.g. `date(15, 3, 2025, time: (13, 0))`.
/// - meeting-type (content, auto): The type of meeting, e.g. `"Styrelsemöte"` or `"Studierådsmöte"`.
///                                 If set to `auto`, the meeting type is detected from the the `meeting`
///                                 parameter.
/// - authors (array): Signatories. Each signatory dict must have at least the key `name`, optionally `message`, `position` and `signature`.
/// - lang (str): The language of the document (same format as `text.lang`).
///               Only "sv" and "en" are supported.
/// - date (datetime): The date at which the document was written.
/// - body (content): The body of the document.
///
/// -> content
#let agenda(
  meeting: none,
  time: none,
  authors: none,
  meeting-type: auto,
  date: datetime.today(),
  lang: "sv",
  body,
) = {
  meeting = z.parse(meeting, z.content(), scope: ("meeting",))
  time = z.parse(time, z.date(), scope: ("time",)) // we dont want coercion here
  date = z.parse(date, z.date(), scope: ("date",))
  authors = z.parse(authors, s.authors(), scope: ("authors",))
  lang = z.parse(lang, s.lang(), scope: ("lang",))

  z.parse(meeting-type, z.content(optional: true), scope: ("meeting-type",))

  let agenda-name = translate("Föredragningslista", "Agenda")
  let (meeting-title, meeting-time) = apply-meeting-detection(meeting-type, meeting, time)

  show: plain-document.with(
    title: [#agenda-name #translate("för", "for") #meeting-title, #meeting-time],
    date: date,
    lang: lang,
    meeting: meeting,
    doc-type: agenda-name,
  )

  show list: agenda-fmt
  body
  author-signatures(authors)
}

/// Swedish binding for `agenda`
#let föredragningslista = agenda
