/// [skip]
//  ^^^^^^ remove this when the issue is fixed

#import "/src/lib.typ": *

#assert.eq(
  catch(() => nomination-proposal[]),
  "assertion failed: nomination-proposal: missing required argument `title`\n  hint: document title, e.g. title: \"Val av Utvecklare\"",
)

#assert.eq(
  catch(() => nomination-proposal(title: "Val av Posten")[]),
  "assertion failed: nomination-proposal: missing required argument `meeting`\n  hint: short meeting identifier, e.g. meeting: \"S12\"",
)

#assert.eq(
  catch(() => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
  )[]),
  "assertion failed: nomination-proposal: missing required argument `candidates`\n  hint: dict of position -> nominee or list of nominees, e.g `candidates: (\"Vice pubmästare\": (\"Truls\", \"Trula\"))`",
)

#assert.eq(
  catch(() => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: ("Posten": "???"),
  )[]),
  "assertion failed: nomination-proposal: missing required argument `authors`\n  hint: list of author dicts, e.g. authors: ((name: \"Truls Teknolog\"),)",
)

// TODO: We should give a more correct message than "missing argument".
#assert.eq(
  catch(() => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: ("Posten": "???"),
    authors: (),
  )[]),
  "assertion failed: nomination-proposal: you need at least one author\n  hint: list of author dicts, e.g. authors: ((name: \"Truls Teknolog\"),)",
)

#assert.eq(
  catch(() => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: ("Posten": "???"),
    authors: "jag",
    stats: "många",
  )[]),
  "assertion failed: `stats` must be a dictionary of position -> number of applicants, e.g `(\"Vice pubmästare\": [0--4])`",
)

#assert.eq(
  catch(() => nomination-proposal(
    title: "Val av Posten",
    meeting: "S67",
    candidates: ("Posten": "???"),
    authors: "jag",
    stats: (:),
  )[]),
  "assertion failed: nomination-proposal: missing required key `Posten`\n  hint: If providing applicant statistics, all positions must be accounted for",
)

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

// Coercion Tests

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
