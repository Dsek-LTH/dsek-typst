#import "deliberation.typ": deliberation
#import "../../../lib/_mod.typ": translate

/// Creates a second reading (andra läsningen) document.
///
/// #set raw(lang: "typst")
/// Apply with `#show: andra-läsningen.with(..)` or `#show: second-reading.with(..)`.
///
/// === Notes
/// - Author signatures are appended automatically through the `authors` parameter.
/// - A paragraph is given extra vertical space before it when it ends with a resolution
///   phrase: Swedish `yrka … på` or `beslut`/`besluta`, or English `move`/`moves`/`decide`.
///
/// === Example
/// ```typst
/// #import "@preview/dsek:0.1.0": *
/// #import strings: styr
///
/// #show: andra-läsningen.with(
///   title: [3.0 flugor i en smäll],
///   meeting: "HTM1",
///   authors: (
///     // position defaults to "Sektionsmedlem" / "Guild member",
///     // message defaults to "Lund, dag som ovan" / "Lund, day as above"
///     (name: "Trula Teknolog", position: styr.ordf),
///   ),
/// )
///
/// Under VTM2 yrkade Truls Teknolog på att få igenom en motion som krävde en andra läsning. Detta är den andra läsningnen.
///
/// Undertecknad yrkar på // extra space is inserted before this paragraph automatically
/// - att bifalla motionen i sin helhet // becomes: *att* bifalla...
/// ```
///
/// - title (content): The title of the motion being responded to.
/// - meeting (str, content): The meeting for which the motion and response were written, e.g. `"HTM1"`.
/// - authors (array): Signatories. Each signatory dict must have at least the key `name`, optionally `message`, `position` and `signature`.
/// - lang (str): The language of the document (same format as `text.lang`).
///               Only "sv" and "en" are supported.
/// - date (datetime): The date at which the document was written.
/// - body (content): The body of the document.
///
/// -> content
#let second-reading(
  title: none,
  meeting: none,
  authors: (),
  lang: "sv",
  date: datetime.today(),
  body,
) = deliberation(
  doc-type: translate("Andra läsningen", "Second reading"),
  title: title,
  meeting: meeting,
  authors: authors,
  lang: lang,
  date: date,
  body,
)

/// Swedish binding for `board-response`
#let andra-läsningen = second-reading
