#import "/src/lib.typ": *
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => minutes[],
  message: "meeting should be required",
)

#assert-panic(
  () => minutes(
    meeting: "vtm3",
    chair: "jag",
    secretary: "du",
  )[],
  message: "attendees should be required",
)

#assert-panic(
  () => minutes(
    meeting: "vtm3",
    attendees: ("jag",),
    secretary: "du",
  )[],
  message: "chair should be required",
)

#assert-panic(
  () => minutes(
    meeting: "vtm3",
    attendees: ("jag",),
    chair: "jag",
  )[],
  message: "secretary should be required",
)

// Malformed arguments.
#assert-panic(
  () => minutes(
    meeting: "vtm3",
    attendees: "jag",
    chair: "jag",
    secretary: "du",
  )[],
  message: "attendees must be an array",
)

#assert-panic(
  () => minutes(
    meeting: "vtm3",
    attendees: (("jag", "Ordförande", (from: [§1]), "extra"),),
    chair: "jag",
    secretary: "du",
  )[],
  message: "attendee entry must have at most 3 elements",
)

#assert-panic(
  () => minutes(
    meeting: "vtm3",
    attendees: (("jag", (when: [§1])),),
    chair: "jag",
    secretary: "du",
  )[],
  message: "2-element attendee presence dict must only have from/to keys",
)

#assert-panic(
  () => minutes(
    meeting: "vtm3",
    attendees: (("jag", "Ordförande", (when: [§1])),),
    chair: "jag",
    secretary: "du",
  )[],
  message: "3-element attendee presence dict must only have from/to keys",
)

#assert-panic(
  () => minutes(
    meeting: "vtm3",
    attendees: ("jag",),
    chair: (namn: "jag"),
    secretary: "du",
  )[],
  message: "author dicts require a `name` key",
)

// User-facing validation messages and hints.
#assert-panic-with(
  () => minutes(
    meeting: "vtm3",
    attendees: (("",),),
    chair: "jag",
    secretary: "du",
  )[],
  "attendees",
  "must provide attendee name",
)

#assert-panic-with(
  () => minutes(
    meeting: "vtm3",
    attendees: (("jag", ""),),
    chair: "jag",
    secretary: "du",
  )[],
  "provided position name must not be empty",
)

#assert-panic-with(
  () => minutes(
    meeting: "vtm3",
    attendees: (("jag", "Ordförande", (from: [])),),
    chair: "jag",
    secretary: "du",
  )[],
  "provided `from` must not be empty",
)

#assert-panic-with(
  () => minutes(
    meeting: "vtm3",
    attendees: (("jag", "Ordförande", (when: [§1])),),
    chair: "jag",
    secretary: "du",
  )[],
  "attendees",
  "Unknown key `when`",
)

// Every attendee form.
#let _ = minutes(
  meeting: "vtm3",
  attendees: (
    "Truls Teknolog",
    ("Trula Teknolog",),
    ("Råsa Pantern", "Ordförande"),
    ("Nomen Nescio", (from: [§1])),
    ("J. Doe", "Sekreterare", (from: [§1], to: [§1])),
    ("Truls Teknolog den andre", "Kassör", (to: [§2])),
  ),
  chair: (name: "Råsa Pantern", signature: none),
  secretary: "J. Doe",
  reviewers: [Truls Teknolog],
)[]

// Reviewers can be names, content or dictionaries.
#let _ = minutes(
  meeting: "vtm3",
  attendees: ("Truls Teknolog", "Trula Teknolog"),
  chair: "Truls Teknolog",
  secretary: "Trula Teknolog",
  reviewers: "Truls Teknolog",
)[]

#let _ = minutes(
  meeting: "vtm3",
  attendees: ("Truls Teknolog", "Trula Teknolog"),
  chair: "Truls Teknolog",
  secretary: "Trula Teknolog",
  reviewers: ("Truls Teknolog", [Trula Teknolog], (name: "Råsa Pantern", signature: none)),
)[]
