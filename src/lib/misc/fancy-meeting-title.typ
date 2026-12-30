#import "../utils/translate.typ": translate

#let board = (
  "(?i)S(\d+)": (sv: "Styrelsemöte S#", en: "Board meeting S#"),
)

#let srd = (
  "(?i)SRD(\d+)": (sv: "Studierådsmöte SRD#", en: "Student Council meeting SRD#"),
)

#let guild = (
  "(?i)HTM-?(\d)": (sv: "Höstterminsmöte #", en: "Guild Autumn Assembly #"),
  "(?i)HTM-extra": (sv: "Extra Höstterminsmöte", en: "Extra Guild Autumn Assembly"),
  "(?i)HTM-val": (sv: "Valmöte", en: "Guild Election Assembly"),
  "(?i)VTM-?(\d)": (sv: "Vårterminsmöte #", en: "Guild Spring Assembly #"),
  "(?i)VTM-extra": (sv: "Extra Vårterminsmöte", en: "Extra Guild Spring Assembly"),
)

#let meetings = board + srd + guild

/// Returns the type of the meeting for a meeting code.
///
/// - meeting (str, content): Meeting code, e.g. `"HTM2"`.
///
/// -> str
#let determine-meeting-type(meeting) = {
  let meeting = if type(meeting) == content { meeting.text } else { meeting }
  for (meeting-type, patterns) in ("board": board, "srd": srd, "guild": guild) {
    for pattern in patterns.keys() {
      if meeting.match(regex(pattern)) != none {
        return meeting-type
      }
    }
  }
}

/// Returns a human-readable title for a meeting code.
///
/// - meeting (str, content): Meeting code, e.g. `"HTM2"`.
///
/// -> content
#let fancy-meeting-title(meeting) = {
  let meeting = if type(meeting) == content { meeting.text } else { meeting }
  for (pattern, title) in meetings {
    let match = meeting.match(regex(pattern))
    if match != none {
      let meeting-number = match.captures.at(0, default: "")
      return translate(
        title.sv.replace(regex("#"), meeting-number),
        title.en.replace(regex("#"), meeting-number),
      )
    }
  }
  meeting
}
