#import "/src/lib.typ": *

// Missing required arguments.
#assert-panic(
  () => policy(
    summary: "Vi har pengar",
    purpose: "Vi vill ha pengar",
    scope: "Skattmästeriet",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
  )[],
  message: "subject should be required",
)

// Malformed arguments.
#assert-panic(
  () => policy(
    subject: "ekonomi",
    summary: "Vi har pengar",
    purpose: "Vi vill ha pengar",
    scope: "Skattmästeriet",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
    use-cover-page: "yes",
  )[],
  message: "use-cover-page must be a boolean",
)

// Valid inputs.
#let _ = policy(
  subject: "ekonomi",
  summary: "Vi har pengar",
  purpose: "Vi vill ha pengar",
  scope: "Skattmästeriet",
  history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
)[]

#let _ = policy(
  subject: "ekonomi",
  summary: "Vi har pengar",
  purpose: "Vi vill ha pengar",
  scope: "Skattmästeriet",
  history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
  use-cover-page: true,
)[]
