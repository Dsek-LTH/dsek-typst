#import "/src/lib.typ": *
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => nomination-proposal(
    meeting: "S67",
    authors: "jag",
    candidates: ("Posten": "???"),
  )[],
  message: "title should be required",
)

#assert-panic(
  () => nomination-proposal(
    title: "Val av Posten",
    authors: "jag",
    candidates: ("Posten": "???"),
  )[],
  message: "meeting should be required",
)

#assert-panic(
  () => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    authors: "jag",
  )[],
  message: "candidates should be required",
)

#assert-panic(
  () => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: ("Posten": "???"),
  )[],
  message: "authors should be required",
)

// Malformed arguments.
#assert-panic(
  () => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: ("Posten": "???"),
    authors: (),
  )[],
  message: "authors must not be empty",
)

#assert-panic(
  () => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: "Posten",
    authors: "jag",
  )[],
  message: "candidates must be a dictionary",
)

#assert-panic(
  () => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: ("Posten": "???"),
    authors: "jag",
    stats: "många",
  )[],
  message: "stats must be a dictionary",
)

#assert-panic(
  () => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: ("Posten": "???"),
    authors: "jag",
    stats: (:),
  )[],
  message: "stats must cover all candidate positions",
)

// Valid inputs.
// Empty candidates are allowed.
#let _ = nomination-proposal(
  title: "Val av Posten",
  meeting: "S67",
  candidates: (:),
  authors: "jag",
)[]

#let _ = nomination-proposal(
  title: "Val av Posten",
  meeting: "S67",
  candidates: ("Posten": "???"),
  authors: "jag",
  stats: ("Posten": [0 -- 4]),
)[]

// Coercion tests.
#let _ = nomination-proposal(
  title: "Val av Posten",
  meeting: "S67",
  candidates: ("Posten": ("???",)),
  authors: ("jag",),
)[]

#let _ = nomination-proposal(
  title: "Val av Posten",
  meeting: "S67",
  candidates: ("Posten": "???"),
  authors: "jag",
)[]

#let _ = nomination-proposal(
  title: "Val av Posten",
  meeting: "S67",
  candidates: ("Posten": "???"),
  authors: ((name: "jag"),),
)[]
