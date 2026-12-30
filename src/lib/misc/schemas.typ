#import "@preview/valkyrie:0.2.2" as z
#import "../utils/translate.typ": translate

#let lang() = z.string(
  assertions: (
    (
      condition: (self, it) => it in ("sv", "en"),
      message: (self, it) => "language `" + it + "` is not supported, choose one of `sv` or `en`",
    ),
  ),
)

#let nonempty-content(msg, optional: false) = z.content(
  optional: optional,
  assertions: (
    (
      condition: (self, it) => it != [] and it != "",
      message: (self, it) => msg,
    ),
  ),
)

#let author(
  msg: translate("Lund, dag som ovan", "Lund, day as above"),
  pos: translate("Sektionsmedlem", "Guild member"),
) = z.dictionary(
  pre-transform: z.coerce.dictionary(it => (name: it)),
  (
    name: z.content(),
    position: z.content(optional: true, default: pos),
    message: z.content(optional: true, default: msg),
    signature: z.content(optional: true),
  ),
)

#let authors(min: none) = z.array(author(), min: min, pre-transform: z.coerce.array)
