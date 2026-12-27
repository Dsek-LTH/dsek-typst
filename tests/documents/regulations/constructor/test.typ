#import "/src/lib.typ": *

#assert.eq(
  catch(() => regulations(lang: "tok")[]),
  "assertion failed: language `tok` is not supported",
)

#let _ = regulations[]
#let _ = regulations(lang: "en")[]
#let _ = regulations(date: datetime(year: 2026, month: 3, day: 15))[]
