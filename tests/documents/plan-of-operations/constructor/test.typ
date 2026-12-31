#import "/src/lib.typ": *
#import "/tests/support.typ": assert-panic-with

// Malformed arguments.
#assert-panic(
  () => plan-of-operations(overview-overrides: (sammanfattning: [Hej]))[],
  message: "overview-overrides must reject unknown keys",
)

#assert-panic(
  () => plan-of-operations(overview-overrides: (summary: 5))[],
  message: "overview-overrides values must be content or strings",
)

#assert-panic(
  () => plan-of-operations(year: "2030")[],
  message: "year must be an integer",
)

// User-facing validation messages.
#assert-panic-with(
  () => plan-of-operations(overview-overrides: (sammanfattning: [Hej]))[],
  "overview-overrides",
  "Unknown key `sammanfattning`",
)

// Valid inputs.
#let _ = plan-of-operations[]
#let _ = plan-of-operations(year: 2030)[]
#let _ = plan-of-operations(lang: "en")[]
#let _ = plan-of-operations(overview-overrides: (summary: [Sammanfattning]))[]

#let _ = plan-of-operations(
  overview-overrides: (
    summary: [Sammanfattning],
    purpose: [Syfte],
    structure: [Upplägg],
    responsibility: [Ansvar],
    reporting: [Rapportering],
  ),
)[]
