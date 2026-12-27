#import "/src/lib.typ": *

#assert.eq(
  catch(() => plan-of-operations(overview-overrides: (sammanfattning: [Hej]))[]),
  "assertion failed: plan-of-operations: incorrect key `sammanfattning`\n  hint: must be one of `summary`, `purpose`, `structure`, `responsibility` or `reporting`",
)

#let _ = plan-of-operations[]
#let _ = plan-of-operations(year: 2030)[]
#let _ = plan-of-operations(lang: "en")[]

#let _ = plan-of-operations(
  overview-overrides: (
    summary: [Sammanfattning],
    purpose: [Syfte],
    structure: [Upplägg],
    responsibility: [Ansvar],
    reporting: [Rapportering],
  ),
)[]
