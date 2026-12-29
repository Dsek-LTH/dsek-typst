#import "/src/lib.typ": proposal
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => proposal(meeting: "htm1", authors: "jag")[],
  message: "title should be required",
)

#assert-panic(
  () => proposal(title: "Budgetrevidering", authors: "jag")[],
  message: "meeting should be required",
)

#assert-panic(
  () => proposal(title: "Budgetrevidering", meeting: "htm1")[],
  message: "authors should be required",
)

// Malformed arguments.
#assert-panic(
  () => proposal(title: "Budgetrevidering", meeting: "htm1", authors: ())[],
  message: "authors must not be empty",
)

#assert-panic(
  () => proposal(title: "Budgetrevidering", meeting: "htm1", authors: ((namn: "jag"),))[],
  message: "author dicts require a `name` key",
)

// User-facing validation messages.
#assert-panic-with(
  () => proposal(title: "Budgetrevidering", meeting: "htm1", authors: ())[],
  "authors",
  "at least 1",
)

// Valid inputs, including author shorthand forms.
#let _ = proposal(title: "Budgetrevidering", meeting: "htm1", authors: "jag")[]
#let _ = proposal(title: "Budgetrevidering", meeting: "htm1", authors: ("jag",))[]
#let _ = proposal(title: "Budgetrevidering", meeting: "htm1", authors: (name: "jag"))[]
#let _ = proposal(title: "Budgetrevidering", meeting: "htm1", authors: ((name: "jag"),))[]
