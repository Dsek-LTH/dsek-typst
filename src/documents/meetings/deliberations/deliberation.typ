#import "../../plain-document.typ": plain-document
#import "../../../lib/_mod.typ": schemas as s
#import "../../../lib/_mod.typ": *

#let deliberation(
  title: none, // required
  meeting: none, // required
  authors: none, // required
  lang: "sv",
  date: datetime.today(),
  doc-type: "",
  body,
) = {
  title = z.parse(title, z.content(), scope: ("title",))
  meeting = z.parse(meeting, z.content(), scope: ("meeting",))
  authors = z.parse(authors, s.authors(min: 1), scope: ("authors",))

  show: plain-document.with(
    title: [#doc-type: #title],
    meeting: meeting,
    lang: lang,
    date: date,
    doc-type: doc-type,
  )

  set document(author: authors.map(a => a.name))
  show par: move-par

  body
  author-signatures(authors)
}
