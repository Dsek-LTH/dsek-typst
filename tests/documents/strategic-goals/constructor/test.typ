/// [skip]
//  ^^^^^^ remove this when the issue is fixed

#import "/src/lib.typ": *

#assert.eq(
  catch(() => strategic-goals[]),
  "assertion failed: strategic-goals: missing required argument `summary`",
)

#assert.eq(
  catch(() => strategic-goals(summary: "Mål")[]),
  "assertion failed: strategic-goals: missing required argument `purpose`",
)

#assert.eq(
  catch(() => strategic-goals(
    summary: "Mål",
    purpose: "Strategi",
  )[]),
  "assertion failed: strategic-goals: missing required argument `scope`",
)

#assert.eq(
  catch(() => strategic-goals(
    summary: "Mål",
    purpose: "Strategi",
    scope: "Hela sektionen",
  )[]),
  "assertion failed: strategic-goals: missing required argument `history`\n  hint: array of (meeting: ..., change: ..., who: ...) dicts, e.g. ((meeting: \"HTM1\", change: \"Uppdaterad enligt proposition\", who: \"Styrelsen genom Truls Teknolog och Trula Teknolog\"),)",
)

#assert.eq(
  catch(() => strategic-goals(
    summary: "Mål",
    purpose: "Strategi",
    scope: "Hela sektionen",
    history: ((meeting: "HTM2"),),
  )[]),
  "assertion failed: strategic-goals (history entry): missing required keys `change`, `who`\n  hint: (meeting: \"HTM1\", change: \"Uppdaterad enligt proposition\", who: \"Styrelsen genom Truls Teknolog och Trula Teknolog\")",
)

#let _ = strategic-goals(
  summary: "Mål",
  purpose: "Strategi",
  scope: "Hela sektionen",
  history: ((meeting: "HTM2", change: "Ursprungligen antagen", who: "Framtidsutskottet"),),
)[]
