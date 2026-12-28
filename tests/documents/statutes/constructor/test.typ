#import "/src/lib.typ": *

#assert.eq(
  catch(() => statutes(lang: "tok")[]),
  "assertion failed: language `tok` is not supported",
)

#let _ = statutes[]
#let _ = statutes(lang: "en")[]
#let _ = statutes(date: datetime(year: 2026, month: 3, day: 15))[]
