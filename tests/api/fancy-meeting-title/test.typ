#import "/src/lib/misc/meeting-detection.typ": determine-meeting-type, fancy-meeting-title

// Meeting type detection.
#let types = (
  ("board", ("S1", "S12", "s3", [S4])),
  ("srd", ("SRD1", "SRD42", "srd7", [SRD03])),
  ("guild", ("HTM1", "HTM-1", "htm2", "HTM-extra", "HTM-val", [*HTM*-val], "VTM1", "VTM-2", "vtm3", "VTM-extra")),
  (none, ("Unknown", "S", "SRD", "HTM", "", [#context "SRD01"], [h - t - m val])),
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
  [h - t - m val],
)

#let render-titles(lang) = {
  set text(lang: lang)
  table(
    columns: (auto, auto),
    ..cases.map(meeting => (meeting, fancy-meeting-title(meeting))).flatten(),
  )
}

= Svenska
#render-titles("sv")

= English
#render-titles("en")
