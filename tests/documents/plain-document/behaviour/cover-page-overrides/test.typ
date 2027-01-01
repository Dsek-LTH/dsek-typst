#import "/src/lib.typ": *

#show: plain-document.with(
  title: "Document title",
  doc-type: "Document",
  cover-page: (
    title: [Cover title],
    subtitle: [Cover subtitle],
    footer: [Cover footer],
  ),
)

= #context document.title

