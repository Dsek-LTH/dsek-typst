#let render-titles(lang, rows) = {
  set text(lang: lang)
  table(
    columns: (auto, auto),
    ..rows.flatten()
  )
}

#let sv = (
  ("S1", "Styrelsemöte S1"),
  ("S12", "Styrelsemöte S12"),
  ("s3", "Styrelsemöte S3"),
  ("SRD1", "Studierådsmöte SRD1"),
  ("SRD42", "Studierådsmöte SRD42"),
  ("srd7", "Studierådsmöte SRD7"),
  ("HTM1", "Höstterminsmöte 1"),
  ("HTM-1", "Höstterminsmöte 1"),
  ("htm2", "Höstterminsmöte 2"),
  ("HTM-extra", "Extra Höstterminsmöte"),
  ("HTM-val", "Valmöte"),
  ("VTM1", "Vårterminsmöte 1"),
  ("VTM-2", "Vårterminsmöte 2"),
  ("vtm3", "Vårterminsmöte 3"),
  ("VTM-extra", "Extra Vårterminsmöte"),
  ("Unknown", "Unknown"),
  ("SRD03", "Studierådsmöte SRD03"),
  ("h - t - m val", "h - t - m val"),
)

#let en = (
  ("S1", "Board meeting S1"),
  ("S12", "Board meeting S12"),
  ("s3", "Board meeting S3"),
  ("SRD1", "Student Council meeting SRD1"),
  ("SRD42", "Student Council meeting SRD42"),
  ("srd7", "Student Council meeting SRD7"),
  ("HTM1", "Guild Autumn Assembly 1"),
  ("HTM-1", "Guild Autumn Assembly 1"),
  ("htm2", "Guild Autumn Assembly 2"),
  ("HTM-extra", "Extra Guild Autumn Assembly"),
  ("HTM-val", "Guild Election Assembly"),
  ("VTM1", "Guild Spring Assembly 1"),
  ("VTM-2", "Guild Spring Assembly 2"),
  ("vtm3", "Guild Spring Assembly 3"),
  ("VTM-extra", "Extra Guild Spring Assembly"),
  ("Unknown", "Unknown"),
  ("SRD03", "Student Council meeting SRD03"),
  ("h - t - m val", "h - t - m val"),
)

= Svenska
#render-titles("sv", sv)

= English
#render-titles("en", en)
