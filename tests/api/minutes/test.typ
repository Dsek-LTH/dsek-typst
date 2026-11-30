#import "/src/lib.typ": *

#assert.eq(
  catch(() => minutes[]),
  "assertion failed: minutes: missing required argument `meeting`\n  hint: short meeting identifier, e.g. meeting: \"HTM1\"",
)

#assert.eq(
  catch(() => minutes(meeting: "vtm3")[]),
  "assertion failed: minutes: missing required argument `attendees`\n  hint: array of (name, position) pairs, e.g. ((\"Truls Teknolog\", \"Kårkontakt\"),)",
)

#assert.eq(
  catch(() => minutes(
    meeting: "vtm3",
    attendees: ("jag",),
  )[]),
  "assertion failed: minutes: missing required argument `chair`",
)

#assert.eq(
  catch(() => minutes(
    meeting: "vtm3",
    attendees: ("jag",),
    chair: "jag",
  )[]),
  "assertion failed: minutes: missing required argument `secretary`",
)

#assert.eq(
  catch(() => minutes(
    meeting: "vtm3",
    attendees: "jag",
    chair: "jag",
    secretary: "du",
  )[]),
  "assertion failed: minutes: `attendees` must be an array, not string\n  hint: each entry is (name, position) or just a name, e.g. (\"Truls Teknolog\", \"Kårkontakt\") or just \"Truls Teknolog\"",
)

// TODO: Prefix the attendee errors with `minutes:` instead of `attendance:`.
#assert.eq(
  catch(() => minutes(
    meeting: "vtm3",
    attendees: (("jag", "Ordförande", (from: [@tmfö]), "extra"),),
    chair: "jag",
    secretary: "du",
  )[]),
  "panicked with: attendance: attendee entry has 4 elements, expected 1 to 3\n  hint: each entry is either just a name, (name, position) or (name, position, (from?: ..., to?: ...)), e.g.\n   - \"Truls Teknolog\" \n   - (\"Truls Teknolog\", \"Kårkontakt\") \n   - (\"Truls Teknolog\", \"Kårkontakt\", (from: [@tmfö]))\n   - (\"Truls Teknolog\", \"Kårkontakt\", (to: [@utskottsrapporter]))\n   - (\"Truls Teknolog\", \"Kårkontakt\", (from: [@tmfö], to: [@utskottsrapporter]))",
)

#assert.eq(
  catch(() => minutes(
    meeting: "vtm3",
    attendees: (("jag", (when: [@tmfö])),),
    chair: "jag",
    secretary: "du",
  )[]),
  "assertion failed: attendance: incorrect key `when`",
)

#assert.eq(
  catch(() => minutes(
    meeting: "vtm3",
    attendees: (("jag", "Ordförande", (when: [@tmfö])),),
    chair: "jag",
    secretary: "du",
  )[]),
  "assertion failed: attendance: incorrect key `when`",
)

// TODO: Prefix the chair and secretary errors with `minutes:` instead of `author-signatures:`.
#assert.eq(
  catch(() => minutes(
    meeting: "vtm3",
    attendees: ("jag",),
    chair: (namn: "jag"),
    secretary: "du",
  )[]),
  "assertion failed: author-signatures: missing required key `name`\n  hint: each author dict needs at least `name`, e.g. (name: \"Truls Teknolog\", position: \"Gammal och dryg\") -- `position`, `message`, and `signature` are optional (but have default values)",
)

// Every attendee form.
#let _ = minutes(
  meeting: "vtm3",
  attendees: (
    "Truls Teknolog",
    ("Trula Teknolog",),
    ("Råsa Pantern", "Ordförande"),
    ("Nomen Nescio", (from: [@tmfö])),
    ("J. Doe", "Sekreterare", (from: [@tmfö], to: [@utskottsrapporter])),
    ("Truls Teknolog den andre", "Kassör", (to: [@utskottsrapporter])),
  ),
  chair: (name: "Råsa Pantern", signature: none),
  secretary: "J. Doe",
  reviewers: [Truls Teknolog],
)[
  = TMFÖ <tmfö>
  = Utskottsrapporter <utskottsrapporter>
]

// Reviewers can be names, content or dictionaries.
#let _ = minutes(
  meeting: "vtm3",
  attendees: ("Truls Teknolog", "Trula Teknolog"),
  chair: "Truls Teknolog",
  secretary: "Trula Teknolog",
  reviewers: "Truls Teknolog",
)[]

#let _ = minutes(
  meeting: "vtm3",
  attendees: ("Truls Teknolog", "Trula Teknolog"),
  chair: "Truls Teknolog",
  secretary: "Trula Teknolog",
  reviewers: ("Truls Teknolog", [Trula Teknolog], (name: "Råsa Pantern", signature: none)),
)[]
