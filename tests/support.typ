/// Asserts that `fn` panics and that the panic message contains all `fragments`. Prefer
/// `assert-panic` when only the fact that something is rejected matters.
#let assert-panic-with(fn, ..fragments) = {
  let msg = catch(fn)
  assert(msg != none, message: "expected a panic, but the call succeeded")
  for fragment in fragments.pos() {
    assert(
      fragment in msg,
      message: "expected panic message to contain `" + fragment + "`, got:\n" + msg,
    )
  }
}
