#import "/src/lib.typ": consideration
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => consideration(meeting: "htm1", authors: "jag")[],
  message: "title should be required",
)

#assert-panic(
  () => consideration(title: "Nu kör vi", authors: "jag")[],
  message: "meeting should be required",
)

#assert-panic(
  () => consideration(title: "Nu kör vi", meeting: "htm1")[],
  message: "authors should be required",
)

// Malformed arguments.
#assert-panic(
  () => consideration(title: "Nu kör vi", meeting: "htm1", authors: ())[],
  message: "authors must not be empty",
)

#assert-panic(
  () => consideration(title: "Nu kör vi", meeting: "htm1", authors: ((namn: "jag"),))[],
  message: "author dicts require a `name` key",
)

// User-facing validation messages.
#assert-panic-with(
  () => consideration(title: "Nu kör vi", meeting: "htm1", authors: ())[],
  "authors",
  "at least 1",
)

// Valid inputs, including author shorthand forms.
#let _ = consideration(title: "Nu kör vi", meeting: "htm1", authors: "jag")[]
#let _ = consideration(title: "Nu kör vi", meeting: "htm1", authors: ("jag",))[]
#let _ = consideration(title: "Nu kör vi", meeting: "htm1", authors: (name: "jag"))[]
#let _ = consideration(title: "Nu kör vi", meeting: "htm1", authors: ((name: "jag"),))[]
