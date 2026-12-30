#import "../misc/_mod.typ": *
#import "../misc/_mod.typ": schemas as s
#import "../fmt/fmt-references.typ": ref-id
#import "translate.typ": translate, translate-str

// TODO: In typst 0.15.0+, we can take a path to the image.
//       We cannot do this at the moment since paths are resolved
//       relative to the file in which the image function was called.

#let signature(
  message,
  name,
  position,
  image: none,
  width: auto,
  signature_height: 15mm,
  minimum_width: 40mm,
) = context {
  let width = if width == auto {
    calc.max(
      measure(message).width,
      measure(name).width,
      measure(position).width,
      minimum_width,
    )
  } else {
    width
  }

  box(
    width: width,
  )[
    #message \
    #box(height: signature_height, align(horizon, image)) \
    #name \
    #position \
  ]
  h(2em)
}

// A helper function to load an image.
#let signature-image = image.with(height: 1fr, fit: "contain")

#let author-signatures(
  authors,
  columns: 3, // TODO: calculate based on longest width?
  create-labels: true,
) = {
  // we shouldnt actually need this bc we already validate in every document type
  // but could maybe be nice to have as a backup?
  _ = z.parse(authors, s.authors(), scope: ("author-signatures",))

  v(1.5em)
  table(
    stroke: none,
    columns: columns,
    row-gutter: 2em,
    ..authors.map(author => {
      let message = author.message
      let position = author.position

      let name = if not create-labels { author.name } else {
        let label-name = if type(author.name) == content {
          to-label(to-text(author.name))
        } else {
          to-label(author.name)
        }

        context {
          show heading: set text(font: text.font, weight: text.weight, size: text.size)
          set heading(depth: ref-id.person, numbering: none, outlined: false)
          [#heading(author.name, supplement: position) #label(label-name)]
        }
      }

      signature(
        author.message,
        box(name),
        author.position,
        image: author.at("signature", default: none),
      )
    })
  )
}
