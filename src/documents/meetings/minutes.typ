#import "../plain-document.typ": plain-document
#import "../../lib/_mod.typ": schemas as s
#import "../../lib/_mod.typ": *

#let z-meeting = z.content()

#let z-chair = s.author(
  msg: translate("Vid mötet", "Presiding"),
  pos: translate("Mötesordförande", "Meeting chair"),
)

#let z-secretary = s.author(
  msg: translate("Vid protokollet", "Recorded by"),
  pos: translate("Mötessekreterare", "Meeting secretary"),
)

#let z-reviewers = z.array(
  s.author(
    msg: translate("Justeras", "Attested by"),
    pos: translate("Justerare", "Minute reviewer"),
  ),
  pre-transform: z.coerce.array,
  optional: true,
)

#let attendee-slots = z.array(
  z.any(),
  min: 1,
  max: 3,
  pre-transform: z.coerce.array,
  post-transform: (self, it) => {
    let a = it.at(0, default: none)
    let b = it.at(1, default: none)
    let c = it.at(2, default: none)
    if type(b) == dictionary and c == none {
      (a, none, b)
    } else {
      (a, b, c)
    }
  },
)

#let attendee-shape = z.tuple(
  s.nonempty-content("must provide attendee name"),
  s.nonempty-content("provided position name must not be empty", optional: true),
  z.dictionary((
    from: s.nonempty-content("provided `from` must not be empty", optional: true),
    to: s.nonempty-content("provided `to` must not be empty", optional: true),
  )),
)

#let z-attendees = (
  z.array(attendee-slots) + (default: none),
  z.array(attendee-shape),
)

/// Constructs description for when a person was present at the meeting.
#let display-presence(from, to) = context {
  if (from, to) != (none, none) {
    translate-str("närvarande", "present")
  }
  if from != none and to == none [
    #translate-str("fr.o.m", "from") #from
  ] else if from == none and to != none [
    #translate-str("t.o.m", "until") #to
  ] else if from != none and to != none [
    #from -- #to
  ]
}

/// Creates a row for the attendance table.
#let make-attendance-row(index, name-pos) = {
  let (name, position, when) = name-pos

  let column-header = if index == 0 [*#translate("Närvaro", "Attendance"):*]

  // This creates a heading that looks exactly like body text.
  // However, headings can carry labels, which means that you can @ref them.
  // Furthermore, you can attach an extra information using the depth parameter,
  // allowing us to differentiate different kinds of pseudo-headings.
  // TODO: Create a function for this since it is used elsewhere.
  let referenceable-name = context [
    #show heading: set text(font: text.font, weight: text.weight, size: text.size)
    #set heading(depth: ref-id.person, numbering: none, outlined: false)
    #heading(name, supplement: position) #label(to-label(name))
  ]

  let from = when.at("from", default: none)
  let to = when.at("to", default: none)

  (
    column-header,
    referenceable-name,
    position,
    display-presence(from, to),
  )
}

/// Constructs a table that shows everyone who attended the meeting.
/// This also includes a persons relevant position and (if applicable) when they arrived/left.
#let attendance(..arguments) = {
  assert(arguments.named().len() == 0)
  let names = arguments.pos()

  show grid.cell: set par(justify: false)
  grid(
    columns: (auto, auto, 1fr, auto),
    align: (auto, auto, auto, right),
    row-gutter: 0.55em,
    column-gutter: 1em,
    stroke: none,

    ..names.enumerate().map(((index, entry)) => make-attendance-row(index, entry)).flatten()
  )
}

/// The watermark to apply over unattested documents.
#let unattested-watermark = {
  set align(center + horizon)
  show rotate: set block(width: 150%)
  rotate(-45deg, text(
    size: 100pt,
    fill: luma(93%),
    weight: "bold",
    translate("OJUSTERAT", "UNATTESTED"),
  ))
}

/// #set raw(lang: "typst")
/// Apply with `#show: protokoll.with(..)` or `#show: minutes.with(..)`.
///
/// === Notes
/// - The title automatically reflects the meeting type based on the meeting
///   name. For example, "S03" automatically becomes "Styrelsemöte S03" / "Board
///   meeting S03", and "HTM1" becomes "Höstterminsmöte 1" / "Guild Autumn
///   Assembly 1". This behaviour can be overriden using the `meeting-type` parameter.
/// - The body uses `/ Term: description` syntax where each term is an agenda item title and the
///   description is the item text. Inside an item, term items are formatted normally.
/// - Items are automatically numbered as §1, §2, … and can be cross-referenced with
///   `@item` (resolves to "§N") or `@item[]` (resolves to "§N Item").
/// - Attendees are auto-labelled so they can be referenced with `@name` or `@name[]`
///   (to include position) anywhere in the document.
///
/// === Example:
/// ```typst
/// #import "@preview/dsek:0.1.0": *
///
/// #show: protokoll.with(
///   meeting: "S06",
///   attendees: (
///     ("Truls Teknolog", "Ordförande"),
///     ("Trula Teknolog", "Informationsansvarig"),
///     ("Råsa Pantern", "Sektionsmaskot", (from: [@tid-och-sätt], to: [@val-av-justerare])),
///     "Pelle Postlös", // name only, no position
///   ),
///   attested: false, // default; set to true to remove watermark
///   chair: [@trulsteknolog],
///   secretary: [@trulateknolog],
///   reviewers: ([@pellepostlös],), // one or more
/// )
///
/// / OFMÖ:
///   @trulsteknolog[] förklarade mötet öppnat 12:15. // Ordförande Truls Teknolog förklarade...
///
/// / Tid och sätt:
///   Tid och sätt godkändes.
///
/// / Val av justerare:
///   Mötet beslöt
///   - att välja @pellepostlös till justerare // *att* välja Pelle Postlös till...
///
/// / Information från kollegierna:
///   / InfoK: Ingen ny information. // normal terms
///
/// / Veckans roliga punkt:
///   @trulateknolog drog en ordvits.
///
/// / Uppföljning\: Veckans roliga punkt:
///
///   @pellepostlös yrkade på
///   - att stryka @veckans-roliga-punkt från protokollet
///   Mötet avslog yrkandet.
///
///   @trulateknolog yrkade på
///   - att åligga @pellepostlös att "komma på något bättre själv då" med uppföljning till nästa styrelsemöte.
///   Mötet biföll yrkandet.
///
/// / OFMA:
///   @trulsteknolog förklarade mötet avslutat 12:18
///
/// Efter mötet såg beslutsuppföljningslistan ut enligt följande:
///
/// #followup(
///   ("S03", [Hitta den försvunna sektionsdiamanten], [Råsa Pantern], "HTM1"),
///   ("S06", [Kom på en bättre ordvits än Trula], [@pellepostlös], "S07"),
/// )
/// ```
///
/// - meeting (str, content): The meeting for which the document was written, e.g. `"HTM1"`.
/// - attendees (array): Attendee list. Each entry is a `name` string/content,
///                      or a 2-element `(name, position)` array. Positions can be entered manually or taken
///                      from the `strings` module.
/// - chair (content): Meeting chair, shown in the signature block.
/// - secretary (content): Meeting secretary, shown in the signature block.
/// - reviewers (array): Optional minute reviewers, shown in the signature block.
/// - meeting-type (content, auto): The type of meeting, e.g. `"Styrelsemöte"` or `"Studierådsmöte"`.
///                                 If set to `auto`, the meeting type is detected from the the `meeting`
///                                 parameter.
/// - attested (bool): Shows "OJUSTERAT"/"UNATTESTED" watermark when `false`.
/// - lang (str): The language of the document (same format as `text.lang`).
///               Only "sv" and "en" are supported.
/// - date (datetime): The date at which the document was written.
/// - body (content): The body of the document.
///
/// -> content
#let minutes(
  meeting: none,
  attendees: none,
  chair: none,
  secretary: none,
  reviewers: none,
  meeting-type: auto,
  attested: false,
  lang: "sv",
  date: datetime.today(),
  body,
) = {
  meeting = z.parse(meeting, z-meeting, scope: ("meeting",))
  chair = z.parse(chair, z-chair, scope: ("chair",))
  secretary = z.parse(secretary, z-secretary, scope: ("secretary",))
  reviewers = z.parse(reviewers, z-reviewers, scope: ("reviewers",))
  attendees = z.parse(attendees, z-attendees, ctx: z.z-ctx(strict: true), scope: ("attendees",))
  attested = z.parse(attested, z.boolean(), scope: ("attested",))
  meeting-type = z.parse(meeting-type, z.content(optional: true), scope: ("meeting-type",))
  lang = z.parse(lang, s.lang(), scope: ("lang",))
  date = z.parse(date, s.date(), scope: ("date",))

  set page(background: if not attested { unattested-watermark })

  let minutes-name = translate("Protokoll", "Meeting minutes")
  let (meeting-title, meeting-time) = apply-meeting-detection(meeting-type, meeting, date)

  show terms: minutes-fmt
  show: plain-document.with(
    title: [#minutes-name #translate("för", "of") #meeting-title, #meeting-time],
    doc-type: minutes-name,
    meeting: meeting,
    lang: lang,
    date: date,
  )

  set document(title: [#minutes-name #meeting], author: to-text(secretary.name))

  attendance(..attendees)
  v(2em)
  body

  author-signatures(
    // Keep all the signatures on the same line unless you have a weird number of reviewers.
    columns: calc.min(2 + reviewers.len(), 4),
    // We have labels in the attendance.
    create-labels: false,
    (secretary, chair, ..reviewers),
  )
}

/// Swedish binding for `minutes`.
#let protokoll = minutes
