/// [skip]
//  ^^^^^^ remove this when the issues are fixed

#import "/src/lib.typ": proposal

#assert.eq(
  catch(() => proposal[]),
  "assertion failed: proposal: missing required argument `title`\n  hint: proposal title, e.g. title: \"Budgetrevidering\"",
)

#assert.eq(
  catch(() => proposal(title: "Budgetrevidering")[]),
  "assertion failed: proposal: missing required argument `meeting`\n  hint: meeting identifier, e.g. meeting: \"HTM1\"",
)

#assert.eq(
  catch(() => proposal(title: "Budgetrevidering", meeting: "htm1")[]),
  "assertion failed: proposal: missing required argument `authors`\n  hint: list of author dicts, e.g. authors: ((name: \"Truls Teknolog\", position: \"Funktionär inom Informationsutskottet\", message: \"Lund, dag som ovan\"),)",
)

// TODO: We should give a more correct message than "missing argument".
#assert.eq(
  catch(() => proposal(title: "Budgetrevidering", meeting: "htm1", authors: ())[]),
  "assertion failed: proposal: you need at least one author\n  hint: list of author dicts, e.g. authors: ((name: \"Truls Teknolog\", position: \"Funktionär inom Informationsutskottet\", message: \"Lund, dag som ovan\"),)",
)

// TODO: Allow coercion for the authors parameter.

#let _ = proposal(title: "Budgetrevidering", meeting: "htm1", authors: "jag")[]
#let _ = proposal(title: "Budgetrevidering", meeting: "htm1", authors: ("jag", ))[]
#let _ = proposal(title: "Budgetrevidering", meeting: "htm1", authors: (name: "jag"))[]

#let _ = proposal(title: "Budgetrevidering", meeting: "htm1", authors: ((name: "jag"),))[]
