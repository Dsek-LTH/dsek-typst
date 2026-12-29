#import "/src/lib.typ": *
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => notice(
    authors: "jag",
    time: datetime.today(),
    location: [E:A],
  )[],
  message: "meeting should be required",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    time: datetime.today(),
    location: [E:A],
  )[],
  message: "authors should be required",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    authors: "jag",
    location: [E:A],
  )[],
  message: "time should be required",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    authors: "jag",
    time: datetime.today(),
  )[],
  message: "location should be required",
)

// Malformed arguments.
#assert-panic(
  () => notice(
    meeting: "S12",
    authors: (),
    time: datetime.today(),
    location: [E:A],
  )[],
  message: "authors must not be empty",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    authors: ((namn: "jag"),),
    time: datetime.today(),
    location: [E:A],
  )[],
  message: "author dicts require a `name` key",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    authors: "jag",
    time: "not a date",
    location: [E:A],
  )[],
  message: "time must be a valid datetime",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    authors: "jag",
    time: datetime.today(),
    location: [E:A],
    lang: "tok",
  )[],
  message: "lang must be sv or en",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    authors: "jag",
    time: datetime.today(),
    location: [E:A],
    adjournment: "imorgon",
  )[],
  message: "adjournment must be a date or a dictionary",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    authors: "jag",
    time: datetime.today(),
    location: [E:A],
    adjournment: (date: datetime.today()),
  )[],
  message: "adjournment dictionary requires a location",
)

#assert-panic(
  () => notice(
    meeting: "S12",
    authors: "jag",
    time: datetime.today(),
    location: [E:A],
    adjournment: (location: [E:B]),
  )[],
  message: "adjournment dictionary requires a date",
)

// User-facing validation messages.
#assert-panic-with(
  () => notice(
    meeting: "S12",
    authors: "jag",
    time: datetime.today(),
    location: [E:A],
    lang: "tok",
  )[],
  "lang",
  "tok",
)

#assert-panic-with(
  () => notice(
    meeting: "S12",
    authors: "jag",
    time: datetime.today(),
    location: [E:A],
    adjournment: (date: datetime.today()),
  )[],
  "adjournment",
  "location",
)

// Valid inputs.
#let _ = notice(
  meeting: "S12",
  location: [E:A],
  authors: "jag",
  time: date(15, 3, 2026, time: (12, 15)),
  adjournment: date(16, 3, 2026, time: (12, 15)),
)[]

#let _ = notice(
  meeting: "S12",
  location: [E:A],
  authors: "jag",
  time: date(15, 3, 2026, time: (12, 15)),
  adjournment: (date: date(16, 3, 2026, time: (12, 15)), location: [E:B]),
)[]

#let _ = notice(
  meeting: [SRD03],
  location: [E:A],
  authors: "jag",
  time: date(15, 3, 2026, time: (12, 15)),
)[]

#let _ = notice(
  meeting: "HTM1",
  location: [E:A],
  authors: "jag",
  time: date(15, 3, 2026, time: (12, 15)),
  meeting-type: [Sektionsmöte],
)[]

// Author shorthand forms.
#let _ = notice(
  meeting: "S12",
  location: [E:A],
  authors: ("jag",),
  time: datetime.today(),
)[]

#let _ = notice(
  meeting: "S12",
  location: [E:A],
  authors: ((name: "jag"),),
  time: datetime.today(),
)[]
