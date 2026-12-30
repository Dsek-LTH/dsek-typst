/// Puts `body` in a block as wide as it is on one line, but no wider than
/// `maximum` or than the space it is placed in, so that long text wraps
/// inside its container instead of running out of it.
///
/// - `maximum`: the widest the block may be, as a length or a share of the
///   available width (`auto` means all of it).
/// - `minimum`: the narrowest the block may be.
/// - `widest`: the pieces whose widest one sets the width, when that is not
///   `body` itself (`auto`).
#let fitted(body, maximum: auto, minimum: 0pt, widest: auto) = layout(size => {
  let available = if maximum == auto {
    size.width
  } else if type(maximum) == ratio {
    maximum * size.width
  } else {
    calc.min(maximum, size.width)
  }
  let pieces = if widest == auto { (body,) } else { widest }
  let natural = calc.max(minimum, ..pieces.map(piece => measure(piece).width))

  block(width: calc.min(natural, available), body)
})
