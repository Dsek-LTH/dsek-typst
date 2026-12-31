#import "/src/lib.typ": *
#import "/tests/support.typ": assert-panic-with

// Missing required arguments.
#assert-panic(
  () => requirements-profile(requirements: ("Godkänd i B2",))[],
  message: "position should be required",
)

#assert-panic(
  () => requirements-profile(position: "Ordförande")[],
  message: "requirements should be required",
)

#assert-panic(
  () => requirements-profile(position: 5, requirements: ("Godkänd i B2",))[],
  message: "position must be content or a string",
)

#assert-panic(
  () => requirements-profile(position: "Ordförande", requirements: (5,))[],
  message: "requirements entries must be content or strings",
)

#assert-panic(
  () => requirements-profile(
    position: "Ordförande",
    requirements: ("Godkänd i B2",),
    year: "2030",
  )[],
  message: "year must be an integer",
)

#assert-panic(
  () => requirements-profile(
    position: "Ordförande",
    requirements: ("Godkänd i B2",),
    mandate: "ett år",
  )[],
  message: "mandate must be a dictionary",
)

#assert-panic(
  () => requirements-profile(
    position: "Ordförande",
    requirements: ("Godkänd i B2",),
    mandate: (from: date(1, 7, 2026)),
  )[],
  message: "mandate requires both from and to",
)

// User-facing validation messages.
#assert-panic-with(
  () => requirements-profile(position: "Ordförande")[],
  "requirements",
  "Expected array",
)

#assert-panic-with(
  () => requirements-profile(
    position: "Ordförande",
    requirements: ("Godkänd i B2",),
    mandate: (from: date(1, 7, 2026)),
  )[],
  "mandate",
  "to",
)

// Valid inputs.
#let _ = requirements-profile(
  position: "Ordförande",
  requirements: ("Godkänd i B2",),
)[]

#let _ = requirements-profile(
  position: "Ordförande",
  requirements: ("Godkänd i B2",),
  merits: ("Erfarenhet av projektledning",),
  year: 2030,
)[]

#let _ = requirements-profile(
  position: "Ordförande",
  requirements: ("Godkänd i B2",),
  mandate: (from: date(1, 7, 2026), to: date(30, 6, 2027)),
)[]
