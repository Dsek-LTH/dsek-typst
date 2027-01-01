#import "/src/lib.typ": *

#show: plain-document.with(
  title: "Document title",
  cover-page: (
    title: [Cover title],
    subtitle: [Cover subtitle],
    footer: [Cover footer],
  ),
)

= #context document.title

