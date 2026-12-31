#import "/src/lib.typ": *
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => governing-document(
    title: "Test",
    purpose: "Vi vill ha en bil",
    scope: "Bilkörare",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
  )[],
  message: "summary should be required",
)

#assert-panic(
  () => governing-document(
    title: "Test",
    summary: "Vi har en bil",
    scope: "Bilkörare",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
  )[],
  message: "purpose should be required",
)

#assert-panic(
  () => governing-document(
    title: "Test",
    summary: "Vi har en bil",
    purpose: "Vi vill ha en bil",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
  )[],
  message: "scope should be required",
)

#assert-panic(
  () => governing-document(
    title: "Test",
    summary: "Vi har en bil",
    purpose: "Vi vill ha en bil",
    scope: "Bilkörare",
  )[],
  message: "history should be required",
)

// Malformed arguments.
#assert-panic(
  () => governing-document(
    title: "Test",
    summary: "Vi har en bil",
    purpose: "Vi vill ha en bil",
    scope: "Bilkörare",
    history: (),
  )[],
  message: "history must not be empty",
)

#assert-panic(
  () => governing-document(
    title: "Test",
    summary: "Vi har en bil",
    purpose: "Vi vill ha en bil",
    scope: "Bilkörare",
    history: ((meeting: "HTM1"),),
  )[],
  message: "history entries require change and who",
)

#assert-panic(
  () => governing-document(
    title: "Test",
    summary: "Vi har en bil",
    purpose: "Vi vill ha en bil",
    scope: "Bilkörare",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen", when: "Igår"),),
  )[],
  message: "history entries must not have unknown keys",
)

// User-facing validation messages.
#assert-panic-with(
  () => governing-document(
    title: "Test",
    summary: "Vi har en bil",
    purpose: "Vi vill ha en bil",
    scope: "Bilkörare",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen", when: "Igår"),),
  )[],
  "history",
  "Unknown key `when`",
)

// Valid input.
#let _ = governing-document(
  title: "Test",
  summary: "Vi har en bil",
  purpose: "Vi vill ha en bil",
  scope: "Bilkörare",
  history: (
    (meeting: "HTM1 2024", change: "Antagen", who: "Styrelsen"),
    (meeting: "S14 2025", change: [Uppdaterad], who: [Styrelsen genom Truls Teknolog]),
  ),
)[]
