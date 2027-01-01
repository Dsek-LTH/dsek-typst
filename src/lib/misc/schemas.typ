#import "@preview/valkyrie:0.2.2" as z
#import "../utils/translate.typ": translate, translate-str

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

#let cover-page-ctx = z.z-ctx(strict: true, remove-optional-none: true)

#let cover-page-schema = z.dictionary(
  default: (enabled: false),
  pre-transform: z.coerce.dictionary(it => (
    enabled: it,
  )),
  (
    enabled: z.boolean(optional: true, default: true),
    title: z.any(optional: true),
    subtitle: z.content(optional: true),
    footer: z.content(optional: true),
  ),
)
