#import "/src/lib.typ": *
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => plain-document[],
  message: "title should be required",
)

// Missing required arguments.
#assert-panic(
  () => plain-document(title: "lipu lawa")[],
  message: "doc-type should be required",
)

// Malformed arguments.
#assert-panic(
  () => plain-document(title: "lipu lawa", doc-type: "doc", lang: "tok")[],
  message: "lang must be sv or en",
)

#assert-panic(
  () => plain-document(title: "lipu lawa", doc-type: "doc", date: "not a date")[],
  message: "date must be a valid datetime",
)

#assert-panic(
  () => plain-document(title: "lipu lawa", doc-type: "doc", cover-page: "yes")[],
  message: "cover-page must be a boolean or dict",
)

#assert-panic(
  () => plain-document(title: "lipu lawa", doc-type: 5)[],
  message: "doc-type must be content or a string",
)

// User-facing validation messages.
#assert-panic-with(
  () => plain-document(title: "lipu lawa", doc-type: "doc", lang: "tok")[],
  "lang",
  "tok",
)

// Valid inputs.
#let _ = plain-document(title: "lipu lawa", doc-type: "doc")[]

#let _ = plain-document(
  title: [Test],
  meeting: "HTM1",
  doc-type: "Policy",
  lang: "en",
  date: datetime(year: 2026, month: 3, day: 15),
  cover-page: true,
)[]

#let _ = plain-document(
  title: [Test],
  meeting: "HTM1",
  doc-type: "Policy",
  lang: "en",
  date: datetime(year: 2026, month: 3, day: 15),
  cover-page: (
    title: [title],
    subtitle: [subtitle],
    footer: [footer],
  ),
)[]
