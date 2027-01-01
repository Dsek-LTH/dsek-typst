#import "governing-document.typ": governing-document
#import "../../lib/_mod.typ": schemas as s
#import "../../lib/_mod.typ": *

/// Creates a policy document.
///
/// #set raw(lang: "typst")
/// Apply with `#show: policy.with(..)`.
///
/// === Notes
/// - The document begins with an "Översikt" / "Overview" section containing the summary, purpose, scope, and a revision history table. A page break separates the Overview section from the body.
///
/// === Example
/// ```typst
/// #import "@preview/dsek:0.1.0": *
///
/// #show: policy.with(
///   subject: "ekonomi", // title becomes "Policy för ekonomi"
///   summary: [Policyn beskriver hur ekonomin på sektionen ska skötas.],
///   purpose: [Syftet med denna policy är att se till att vi inte bryter lagen.],
///   scope: [Sektionen i sin helhet. Men mest Skattmästeriet.],
///   history: (
///     (
///       meeting: "VTM-extra 2022",
///       change: [Tog bort kapitlet om "kreativ bokföring"],
///       who: "Styrelsen genom Truls Teknolog",
///     ),
///   ),
/// )
///
/// = Sektionsbil
///
/// Sektionsbilen är i särklass sektionens #remove[mest]#add[minst] värdefulla ägodel. // highlight to show diff
///
/// = Bokslut
///
/// Bokslut måste lämnas in senast när Skattmästaren känner för det.
/// ```
///
/// - subject (content): The subject of the policy, e.g. `"Val"` or `"Tackverksamhet"`.
/// - summary (content): Description of what this document covers.
/// - purpose (content): Why this document exists.
/// - scope (content): Who or what this document applies to.
/// - history (array): Modification history.
///                    Each entry is a dict with required keys `meeting`, `change`, and `who`.
/// - lang (str): The language of the document (same format as `text.lang`).
///               Only "sv" and "en" are supported.
/// - date (datetime): The date at which the document was written.
/// - cover-page (bool, dict): Whether to render the title on a separate cover page instead of a heading.
///                            Use `true` for default, or override specific values using `(title: content, subtitle: content, footer: content)`
/// - body (content): The body of the document.
///
/// -> content
#let policy(
  subject: none,
  summary: none,
  purpose: none,
  scope: none,
  history: none,
  date: datetime.today(),
  lang: "sv",
  cover-page: false,
  body,
) = {
  subject = z.parse(subject, z.content(), scope: ("subject",))

  let policy-name = "Policy"

  governing-document(
    title: [#policy-name #translate("för", "for") #subject],
    summary: summary,
    purpose: purpose,
    scope: scope,
    history: history,
    date: date,
    lang: lang,
    doc-type: policy-name,
    cover-page: cover-page,
    body,
  )
}
