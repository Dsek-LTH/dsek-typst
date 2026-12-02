/// [skip]
//  ^^^^^^ remove this when the issue is fixed

#import "/src/lib.typ": *

#assert.eq(
  catch(() => policy[]),
  "assertion failed: policy: missing required argument `subject`",
)

#assert.eq(
  catch(() => policy(subject: "ekonomi")[]),
  "assertion failed: policy: missing required argument `summary`",
)

#assert.eq(
  catch(() => policy(
    subject: "ekonomi",
    summary: "Vi har pengar",
  )[]),
  "assertion failed: policy: missing required argument `purpose`",
)

#assert.eq(
  catch(() => policy(
    subject: "ekonomi",
    summary: "Vi har pengar",
    purpose: "Vi vill ha pengar",
  )[]),
  "assertion failed: policy: missing required argument `scope`",
)

#assert.eq(
  catch(() => policy(
    subject: "ekonomi",
    summary: "Vi har pengar",
    purpose: "Vi vill ha pengar",
    scope: "Skattmästeriet",
  )[]),
  "assertion failed: policy: missing required argument `history`\n  hint: array of (meeting: ..., change: ..., who: ...) dicts, e.g. ((meeting: \"HTM1\", change: \"Uppdaterad enligt proposition\", who: \"Styrelsen genom Truls Teknolog och Trula Teknolog\"),)",
)

#assert.eq(
  catch(() => policy(
    subject: "ekonomi",
    summary: "Vi har pengar",
    purpose: "Vi vill ha pengar",
    scope: "Skattmästeriet",
    history: ((meeting: "HTM1"),),
  )[]),
  "assertion failed: policy (history entry): missing required keys `change`, `who`\n  hint: (meeting: \"HTM1\", change: \"Uppdaterad enligt proposition\", who: \"Styrelsen genom Truls Teknolog och Trula Teknolog\")",
)

#assert.eq(
  catch(() => policy(
    subject: "ekonomi",
    summary: "Vi har pengar",
    purpose: "Vi vill ha pengar",
    scope: "Skattmästeriet",
    history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen", when: "Igår"),),
  )[]),
  "assertion failed: policy (history entry): incorrect key `when`\n  hint: (meeting: \"HTM1\", change: \"Uppdaterad enligt proposition\", who: \"Styrelsen genom Truls Teknolog och Trula Teknolog\")",
)

#let _ = policy(
  subject: "ekonomi",
  summary: "Vi har pengar",
  purpose: "Vi vill ha pengar",
  scope: "Skattmästeriet",
  history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
)[]

#let _ = policy(
  subject: "ekonomi",
  summary: "Vi har pengar",
  purpose: "Vi vill ha pengar",
  scope: "Skattmästeriet",
  history: ((meeting: "HTM1", change: "Antagen", who: "Styrelsen"),),
  use-cover-page: true,
)[]
