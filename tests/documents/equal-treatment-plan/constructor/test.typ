#import "/src/lib.typ": *

// Missing required arguments.
#assert-panic(
  () => equal-treatment-plan[],
  message: "committee should be required",
)

// Malformed arguments.
#assert-panic(
  () => equal-treatment-plan(committee: 5)[],
  message: "committee must be content or a string",
)

#assert-panic(
  () => equal-treatment-plan(committee: "sexet", year: "2026")[],
  message: "year must be an integer",
)

// Valid inputs.
#let _ = equal-treatment-plan(committee: "sexet")[]
#let _ = equal-treatment-plan(committee: "", year: 2026)[]
#let _ = equal-treatment-plan(committee: [Källarmästeriet], year: 2026)[]
