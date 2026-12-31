#import "../utils/translate.typ": translate
#import "schemas.typ": z
#import "text.typ": to-text
#import "../utils/date.typ": format-date-verbose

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

#let meeting-schema = z.content(post-transform: (_, it) => to-text(it))

/// Returns the type of the meeting for a meeting code.
///
/// - meeting (str, content): Meeting code, e.g. `"HTM2"`.
///
/// -> str
#let determine-meeting-type(meeting) = {
  meeting = z.parse(meeting, meeting-schema)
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
  meeting = z.parse(meeting, meeting-schema)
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

/// Transforms a meeting-type, a meeting code and a time into the correct title and time for display.
///
/// - meeting-type (auto, str): Override for meeting type, unless set to auto
/// - meeting (str, content): Meeting code, e.g `"HTM2"`.
/// - time (datetime): The time the meeting takes place.
///
/// -> (content, content)
#let apply-meeting-detection(meeting-type, meeting, time) = {
  let meeting-title = if meeting-type == auto {
    fancy-meeting-title(meeting)
  } else {
    [#meeting-type #meeting]
  }

  let meeting-time = if meeting-type == auto and determine-meeting-type(meeting) == "guild" {
    time.year()
  } else {
    context format-date-verbose(time)
  }

  (meeting-title, meeting-time)
}

