#import "/src/lib.typ": *

#show: plain-document.with(
  title: "Cover title",
  doc-type: "Document",
  cover-page: (
    subtitle: [Cover subtitle],
    footer: [Cover footer],
  ),
)

= Document title
