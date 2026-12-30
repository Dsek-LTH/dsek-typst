#import "/src/lib/misc/fancy-meeting-title.typ": determine-meeting-type, fancy-meeting-title

// Meeting type detection.
#let types = (
  ("board", ("S1", "S12", "s3", [S4])),
  ("srd", ("SRD1", "SRD42", "srd7", [SRD03])),
  ("guild", ("HTM1", "HTM-1", "htm2", "HTM-extra", "HTM-val", "VTM1", "VTM-2", "vtm3", "VTM-extra")),
  (none, ("Unknown", "S", "SRD", "HTM", "")),
)

#for (expected, meetings) in types {
  for meeting in meetings {
    assert.eq(determine-meeting-type(meeting), expected)
  }
}

#let cases = (
  "S1",
  "S12",
  "s3",
  "SRD1",
  "SRD42",
  "srd7",
  "HTM1",
  "HTM-1",
  "htm2",
  "HTM-extra",
  "HTM-val",
  "VTM1",
  "VTM-2",
  "vtm3",
  "VTM-extra",
  "Unknown",
  [SRD03],
)

#let meeting-code(meeting) = if type(meeting) == content { meeting.text } else { meeting }

#let render-titles(lang) = {
  set text(lang: lang)
  table(
    columns: (auto, auto),
    ..cases.map(meeting => (raw(meeting-code(meeting)), fancy-meeting-title(meeting))).flatten(),
  )
}

= Svenska
#render-titles("sv")

= English
#render-titles("en")
