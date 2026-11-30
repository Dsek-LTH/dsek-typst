#import "/src/lib.typ": *

#assert.eq(
  catch(() => requirements-profile[]),
  "assertion failed: requirements-profile: missing required argument `position`\n  hint: the position title, e.g. position: \"Vice ordförande\"",
)

#assert.eq(
  catch(() => requirements-profile(position: "Ordförande")[]),
  "assertion failed: requirements-profile: missing required argument `requirements`\n  hint: array of requirements, e.g. requirements: (\"Ansvarsfull\", \"Stresshanteringsförmåga\", \"Godkänd i B2an\")",
)

#assert.eq(
  catch(() => requirements-profile(
    position: "Ordförande",
    requirements: ("Godkänd i B2",),
    mandate: "ett år",
  )[]),
  "assertion failed: mandate must be a dictionary\n  hint: use e.g `mandate: (from: date(1, 7, 2026), to: date(31, 6, 2027))`, or set mandate: auto for the full calendar year",
)

#assert.eq(
  catch(() => requirements-profile(
    position: "Ordförande",
    requirements: ("Godkänd i B2",),
    mandate: (from: date(1, 7, 2026)),
  )[]),
  "assertion failed: requirements-profile (mandate): missing required key `to`\n  hint: use e.g `mandate: (from: date(1, 7, 2026), to: date(31, 6, 2027))`, or set mandate: auto for the full calendar year",
)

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

// TODO: A single string requirement is iterated per character instead of being coerced to an array.
#let _ = requirements-profile(
  position: "Ordförande",
  requirements: "Godkänd i B2",
)[]
