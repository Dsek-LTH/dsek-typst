#import "../plain-document.typ": plain-document
#import "../../lib/_mod.typ": schemas as s
#import "../../lib/_mod.typ": *
#import "../../lib/utils/date.typ": format-date, format-time

#let adjournment-schema = z.dictionary(
  (
    date: z.date(),
    location: z.content(),
  ),
  pre-transform: z.coerce.dictionary(it => (date: it, location: [])),
  optional: true,
)

/// Creates a meeting notice/summons (kallelse) document.
///
/// #set raw(lang: "typst")
/// Apply with `#show: kallelse.with(..)` or `#show: notice.with(..)`.
///
/// === Notes
/// - The title automatically reflects the meeting type based on the meeting
///   name. For example, "S03" automatically becomes "Styrelsemöte S03" / "Board
///   meeting S03", and "HTM1" becomes "Höstterminsmöte 1" / "Guild Autumn
///   Assembly 1". This behaviour can be overriden using the `meeting-type` parameter.
/// - A "Tid och plats" / "Time and location" block is automatically prepended to the body.
/// - The body can include either free-form text or a numbered list using bracket syntax
///   `- [Action] Item name` similar to the `agenda` function.
///
///   - The action label (e.g. `Beslut`, `Information`) goes inside the brackets; leave the
///     brackets empty for no action (e.g. for OFMÖ / OFMA).
///     If any item does not begin with brackets, the whole list is left unformatted (no error).
///   - Links attached to an item (using `+ #link("link.com")` in a sublist to an item)
///     are collected into the Annex / Bilaga column and numbered in order of appearance.
///     Referring to the same link more than once gives it the same number. A link written
///     with a custom label (display text different from the URL) is shown as-is and is not numbered.
///
/// === Example
/// ```typst
/// #import "@preview/dsek:0.1.0": *
///
/// #show: kallelse.with(
///   meeting: "S05",
///   time: date(15, 3, 2025, time: (13, 0)),
///   location: [E:A, LTH],
///   authors: (
///     // position defaults to "Sektionsmedlem" / "Guild member",
///     // message defaults to "Lund, dag som ovan" / "Lund, day as above"
///     (name: "Truls Teknolog", position: "Ordförande"),
///   ),
/// )
///
/// Kära Sektionsmedlemmar,
///
/// idag har vi den stora äran att än en gång få kalla er till sektionsmöte.
/// Tyvärr räckte inte budgeten till fika, men vi hoppas att ni kommer ändå.
///
/// - [] OFMÖ // [] = no action label
/// - [Sång] Sektionshymn
///   + #link("https://dsek.se/hymn")[Text]    // link shown in Bilaga / Annex column with label Text
/// - [Beslut] Val av justerare
/// - [Information] Ekonomisk status
///   + #link("https://dsek.se/rambudget")     // numbered: 1
///   + #link("https://dsek.se/detaljbudget")  // numbered: 2
/// - [Beslut] Motion: Jag tycker sektionen borde ha Financial Times
///   + #link("https://dsek.se/rambudget")     // numbered: 1 (same link)
/// - [] OFMA
/// ```
///
/// - meeting (str, content): The meeting for which the document was written, e.g. `"HTM1"`.
/// - authors (array): Signatories. Each signatory dict must have at least the key `name`, optionally `message`, `position` and `signature`.
/// - time (datetime): Meeting date and time. Use `date()`, e.g. `date(15, 3, 2025, time: (13, 0))`.
/// - location (str, content): Meeting venue, e.g. `[E:1124]`.
/// - adjournment (datetime, dict): Optional planned adjournment, shown in the time/location block.
///                                 Either a `date(...)` or a dictionary `(date: date(...), location: [...])`.
/// - meeting-type (content, auto): The type of meeting, e.g. `"Styrelsemöte"` or `"Studierådsmöte"`.
///                           If set to `auto`, the meeting type is detected from the the `meeting`
///                           parameter.
/// - lang (str): The language of the document (same format as `text.lang`).
///               Only "sv" and "en" are supported.
/// - date (datetime): The date at which the document was written.
/// - body (content): The body of the document.
///
/// -> content
#let notice(
  meeting: none,
  time: none,
  location: none,
  adjournment: none,
  authors: none,
  meeting-type: auto,
  lang: "sv",
  date: datetime.today(),
  body,
) = {
  meeting = z.parse(meeting, z.content(), scope: ("meeting",))
  time = z.parse(time, z.date(), scope: ("time",))
  date = z.parse(date, z.date(), scope: ("date",))
  authors = z.parse(authors, s.authors(min: 1), scope: ("authors",))
  lang = z.parse(lang, s.lang(), scope: ("lang",))
  location = z.parse(location, z.content(), scope: ("location",))
  adjournment = z.parse(adjournment, adjournment-schema, scope: ("adjournment",))

  z.parse(meeting-type, z.content(optional: true), scope: ("meeting-type",))

  let notice-name = translate("Kallelse", "Notice")
  let (meeting-title, meeting-time) = apply-meeting-detection(meeting-type, meeting, time)

  show: plain-document.with(
    title: [#notice-name #translate("till", "for") #meeting-title, #meeting-time],
    date: date,
    lang: lang,
    meeting: meeting,
    doc-type: notice-name,
  )

  set document(title: [#notice-name #meeting #time.year()])

  heading(
    numbering: none,
    depth: 2,
    translate("Tid och plats", "Time and location"),
  )
  v(0.5em)

  let format-date-and-time(time) = context {
    let day = format-date(time)
    let time = format-time(time)

    [
      #day.replace(regex("^\w"), m => upper(m.text))
      #translate([klockan], [at])
      #time
    ]
  }

  let date-and-time = (
    [*#translate("Tid", "Time"):*],
    format-date-and-time(time),
    [*#translate("Plats", "Location"):*],
    location,
  )

  if adjournment != none {
    date-and-time.push([*#translate("Ajourneringsdag", "Adjournment day")*:])
    date-and-time.push(
      [
        #format-date-and-time(adjournment.date)
        #if adjournment.location != [] [
          #context translate-str("i", "in")
          #adjournment.location
        ]
      ],
    )
  }

  grid(
    columns: (auto, 1fr),
    stroke: none,
    row-gutter: 1em,
    column-gutter: 1em,
    ..date-and-time
  )

  show list: agenda-fmt.with(make-heading: true)
  v(1.5em)
  body
  author-signatures(authors)
}

/// Swedish binding for `notice`
#let kallelse = notice
