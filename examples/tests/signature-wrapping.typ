#import "../../src/lib/utils/signatures.typ": author-signatures

#context {
  let short = (message: "Signed by", name: "Alex Example", position: "Member")
  let other-authors = ((name: "Blair Example"), (name: "Casey Example"))
  let width = 150mm
  let baseline = measure(author-signatures((short,) + other-authors), width: width).height
  let long-text = "This signature field contains a long line that needs to wrap inside the space available to one author."

  for field in ("message", "name", "position") {
    let author = short
    author.insert(field, long-text)
    let height = measure(author-signatures((author,) + other-authors), width: width).height
    assert(height > baseline, message: "Long signature " + field + " should wrap")
  }
}
