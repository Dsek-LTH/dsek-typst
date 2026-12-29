#import "/src/lib.typ": *
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => agenda(meeting: "htm1")[],
  message: "time should be required",
)

#assert-panic(
  () => agenda(time: datetime.today())[],
  message: "meeting should be required",
)

// Malformed arguments.
#assert-panic(
  () => agenda(meeting: "htm1", time: "not a date")[],
  message: "time must be a valid date",
)

#assert-panic(
  () => agenda(meeting: "htm1", time: datetime.today(), lang: "tok")[],
  message: "lang must be sv or en",
)

#assert-panic(
  () => agenda(
    meeting: "htm1",
    time: datetime.today(),
    authors: ((namn: "Truls Teknolog"),),
  )[],
  message: "author dicts require a `name` key",
)

#assert-panic-with(
  () => agenda(meeting: "htm1", time: datetime.today(), lang: "tok")[],
  "lang",
  "tok",
)

// Valid inputs.
#let _ = agenda(
  time: datetime.today(),
  meeting: "htm1",
)[]

#let _ = agenda(
  time: date(15, 3, 2026, time: (17, 15)),
  meeting: "HTM1",
  authors: (
    (name: "Truls Teknolog", position: "Talman"),
    (name: "Trula Teknolog", message: "För styrelsen"),
  ),
)[]

// Author shorthand forms.
#let _ = agenda(
  time: date(15, 3, 2026, time: (17, 15)),
  meeting: "HTM1",
  authors: "Truls Teknolog",
)[]

#let _ = agenda(
  time: date(15, 3, 2026, time: (17, 15)),
  meeting: "HTM1",
  authors: ([Truls Teknolog], [Trula Teknolog]),
)[]

// Empty meeting and explicit empty authors are allowed override values.
#let _ = agenda(time: datetime.today(), meeting: "", authors: ())[]
