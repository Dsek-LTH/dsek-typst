#import "/src/lib.typ": *

#show: notice.with(
  meeting: "S12",
  time: date(15, 3, 2026, time: (17, 15)),
  location: [E:A],
  adjournment: (date: date(16, 3, 2026, time: (17, 15)), location: [E:B]),
  authors: ((name: "Truls Teknolog"),),
  date: datetime(year: 2026, month: 3, day: 1),
  lang: "en",
)

- [] Opening
- [Decision] Election of adjusters
  + #link("https://dsek.se/budget")
- [] Closing
