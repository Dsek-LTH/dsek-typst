/// [skip]
//  ^^^^^^ remove this when the issues are fixed

#import "/src/lib.typ": *

#assert.eq(
  catch(() => notice[]),
  "assertion failed: notice: missing required argument `meeting`\n  hint: short meeting identifier, e.g. meeting: \"HTM1\"",
)

#assert.eq(
  catch(() => notice(meeting: "S12")[]),
  "assertion failed: notice: missing required argument `location`\n  hint: meeting venue, e.g. location: [E:1124]",
)

#assert.eq(
  catch(() => notice(meeting: "S12", location: [E:A])[]),
  "assertion failed: notice: missing required argument `authors`\n  hint: list of author dicts, e.g. authors: ((name: \"Truls Teknolog\"),)",
)

#assert.eq(
  catch(() => notice(meeting: "S12", location: [E:A], authors: "jag")[]),
  "assertion failed: notice: missing required argument `time`\n  hint: use the date() helper, e.g. time: date(15, 3, 2026, time: (12, 15))",
)

// TODO: Prefix the adjournment errors with `notice:`.
#assert.eq(
  catch(() => notice(
    meeting: "S12",
    location: [E:A],
    authors: "jag",
    time: datetime.today(),
    adjournment: "imorgon",
  )[]),
  "assertion failed: notice: use either a single `date(...)` or a dictionary `(date: date(...), location: [...])`",
)

#assert.eq(
  catch(() => notice(
    meeting: "S12",
    location: [E:A],
    authors: "jag",
    time: datetime.today(),
    adjournment: (date: datetime.today()),
  )[]),
  "assertion failed: notice: missing required key `location`\n  hint: use either a single `date(...)` or a dictionary `(date: date(...), location: [...])`",
)

#let _ = notice(
  meeting: "S12",
  location: [E:A],
  authors: "jag",
  time: date(15, 3, 2026, time: (12, 15)),
  adjournment: date(16, 3, 2026, time: (12, 15)),
)[]

#let _ = notice(
  meeting: "S12",
  location: [E:A],
  authors: "jag",
  time: date(15, 3, 2026, time: (12, 15)),
  adjournment: (date: date(16, 3, 2026, time: (12, 15)), location: [E:B]),
)[]

#let _ = notice(
  meeting: [SRD03],
  location: [E:A],
  authors: "jag",
  time: date(15, 3, 2026, time: (12, 15)),
)[]

#let _ = notice(
  meeting: "HTM1",
  location: [E:A],
  authors: "jag",
  time: date(15, 3, 2026, time: (12, 15)),
  meeting-type: [Sektionsmöte],
)[]

// Coercion Tests

#let _ = notice(meeting: "S12", location: [E:A], authors: ("jag",), time: datetime.today())[]
#let _ = notice(meeting: "S12", location: [E:A], authors: ((name: "jag"),), time: datetime.today())[]
