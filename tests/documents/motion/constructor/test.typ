#import "/src/lib.typ": motion
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => motion(meeting: "htm1", authors: "jag")[],
  message: "title should be required",
)

#assert-panic(
  () => motion(title: "Nu kör vi", authors: "jag")[],
  message: "meeting should be required",
)

#assert-panic(
  () => motion(title: "Nu kör vi", meeting: "htm1")[],
  message: "authors should be required",
)

// Malformed arguments.
#assert-panic(
  () => motion(title: "Nu kör vi", meeting: "htm1", authors: ())[],
  message: "authors must not be empty",
)

#assert-panic(
  () => motion(title: "Nu kör vi", meeting: "htm1", authors: ((namn: "jag"),))[],
  message: "author dicts require a `name` key",
)

// User-facing validation messages.
#assert-panic-with(
  () => motion(title: "Nu kör vi", meeting: "htm1", authors: ())[],
  "authors",
  "at least 1",
)

// Valid inputs, including author shorthand forms.
#let _ = motion(title: "Nu kör vi", meeting: "htm1", authors: "jag")[]
#let _ = motion(title: "Nu kör vi", meeting: "htm1", authors: ("jag",))[]
#let _ = motion(title: "Nu kör vi", meeting: "htm1", authors: (name: "jag"))[]
#let _ = motion(title: "Nu kör vi", meeting: "htm1", authors: ((name: "jag"),))[]
