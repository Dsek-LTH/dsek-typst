#import "/src/lib.typ": *

// Missing required arguments.
#assert-panic(
  () => guideline(
    summary: "Vi har en bil",
    purpose: "Vi vill ha en bil",
    scope: "Bilkörare",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
  )[],
  message: "subject should be required",
)

// Malformed arguments.
#assert-panic(
  () => guideline(
    subject: "Bil",
    summary: "Vi har en bil",
    purpose: "Vi vill ha en bil",
    scope: "Bilkörare",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
    use-cover-page: "yes",
  )[],
  message: "use-cover-page must be a boolean",
)

// Valid input.
#let _ = guideline(
  subject: "Bil",
  summary: "Vi har en bil",
  purpose: "Vi vill ha en bil",
  scope: "Bilkörare",
  history: (
    (meeting: "HTM1 2024", change: "Antagen", who: "Styrelsen"),
    (meeting: "S14 2025", change: [Uppdaterad], who: [Styrelsen genom Truls Teknolog]),
  ),
)[]
