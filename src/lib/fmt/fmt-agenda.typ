#import "../misc/layout.typ": fitted
#import "../utils/translate.typ": translate

/// Checks if a list item is on the form `[text] more text`.
#let is-valid-agenda-item(item) = {
  // If the item contains brackets, the content gets split into a `sequence` and all sequences have children.
  if not item.body.has("children") {
    return false
  }

  let children = item.body.children

  let valid-opening = children.first().at("text", default: "") == "["
  let valid-closing = children.any(child => child.at("text", default: "") == "]")

  valid-opening and valid-closing
}

/// Detects if a link was produced by `link("https://example.com")` (without adding a body).
/// This means that the link should be displayed as a number.
/// This will give a false positive if you pass the same value to the body as the url.
#let should-link-be-numbered(link) = {
  link.body.func() == text and link.body.text == link.dest
}

/// Creates a map from a URL string to a `link` object from a list of `link` objects.
/// Unless a link has a specific display set, an incrementing number will be used.
#let link-formatter(links) = {
  let numbers = (:)
  let counter = 1

  for link in links {
    let url = link.dest

    if url not in numbers {
      if should-link-be-numbered(link) {
        numbers.insert(url, std.link(url)[#counter])
        counter += 1
      }
    }
  }

  link => {
    if should-link-be-numbered(link) {
      numbers.at(link.dest)
    } else {
      link
    }
  }
}

/// Partitions a sequence (taken from a list item) into the initial text part
/// and the proceeding links (which is specified as an enumerated sublist).
#let partition-text-and-links(sequence) = (
  sequence.filter(x => x.func() != enum.item).join(),
  sequence.filter(x => x.func() == enum.item).map(item => item.body),
)

/// Converts an item into a row in the resulting table.
#let make-table-row(item, index, format-link, label-width) = {
  let (open, ..rest) = item.body.children

  assert.eq(open.text, "[")

  let closing-bracket-index = rest.position(child => child.has("text") and child.text == "]")
  assert(closing-bracket-index != none)

  let label = rest.slice(0, closing-bracket-index).join()
  let rest = rest.slice(closing-bracket-index + 1)

  let (item-text, links) = partition-text-and-links(rest)

  (
    [§#index],
    [
      #set par(justify: false)
      #item-text
    ],
    [
      #set par(justify: false)
      #fitted(label, maximum: label-width)
    ],
    [
      #set par(justify: false)
      #set text(number-type: "lining")
      #fitted(links.map(format-link).join([, ]), maximum: 55pt)
    ],
  )
}

/// Formatting for `list` to make an agenda.
#let agenda-fmt(make-heading: false, unstyled) = {
  let items = unstyled.children

  // Only format if the syntax is correct.
  if not items.all(is-valid-agenda-item) {
    return unstyled
  }

  // The `+` lists with links.
  let sub-lists =  items.map(item =>
    item.body.children.filter(child => child.func() == enum.item)
  )

  let links = sub-lists
    .flatten()
    .map(item => item.body)

  let format-link = link-formatter(links)

  if make-heading {
    heading(numbering: none, depth: 2, translate("Föredragningslista", "Agenda"))
  }

  let header-row(..cells) = grid.header(
    grid.hline(stroke: 0.4pt, position: bottom),
    ..cells.map(c => grid.cell(inset: (bottom: 0.5em))[*#c*]),
    v(0em),
  )

  v(1em)
  // A long action wraps in a quarter of the width, so the item keeps the rest.
  layout(size => grid(
    columns: (auto, 1fr, auto, auto),
    stroke: none,
    row-gutter: (0em, 0.5em, par.leading),
    column-gutter: 1em,

    header-row(
      sym.numero,
      translate("Ärende", "Item"),
      translate("Åtgärd", "Action"),
      translate("Bilaga", "Annex"),
    ),
    ..unstyled
      .children
      .enumerate(start: 1)
      .map(((index, item)) => make-table-row(item, index, format-link, size.width * 25%))
      .flatten(),
  ))
}
