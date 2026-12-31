#import "/src/lib.typ": board-response
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => board-response(meeting: "htm1", authors: "jag")[],
  message: "title should be required",
)

#assert-panic(
  () => board-response(title: "Nu kör vi", authors: "jag")[],
  message: "meeting should be required",
)

#assert-panic(
  () => board-response(title: "Nu kör vi", meeting: "htm1")[],
  message: "authors should be required",
)

// Malformed arguments.
#assert-panic(
  () => board-response(title: "Nu kör vi", meeting: "htm1", authors: ())[],
  message: "authors must not be empty",
)

#assert-panic(
  () => board-response(title: "Nu kör vi", meeting: "htm1", authors: ((namn: "jag"),))[],
  message: "author dicts require a `name` key",
)

// User-facing validation messages.
#assert-panic-with(
  () => board-response(title: "Nu kör vi", meeting: "htm1", authors: ())[],
  "authors",
  "at least 1",
)

// Valid inputs, including author shorthand forms.
#let _ = board-response(title: "Nu kör vi", meeting: "htm1", authors: "jag")[]
#let _ = board-response(title: "Nu kör vi", meeting: "htm1", authors: ("jag",))[]
#let _ = board-response(title: "Nu kör vi", meeting: "htm1", authors: (name: "jag"))[]
#let _ = board-response(title: "Nu kör vi", meeting: "htm1", authors: ((name: "jag"),))[]
