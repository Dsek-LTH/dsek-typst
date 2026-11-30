#import "/src/lib.typ": *

// An odd number of positions splits the columns unevenly,
// and positions with four or more candidates show a count.
#show: nomination-proposal.with(
  title: "Val av funktionärer",
  meeting: "S12",
  candidates: (
    "Ordförande": "Trula Teknolog",
    "Sexmästare": ("A", "B", "C"),
    "Krögare": ("A", "B", "C", "D"),
    "Pubmästare": ("A", "B", "C", "D", "E", "F", "G"),
    "Cafémästare": (),
  ),
  stats: (
    "Ordförande": [0 -- 4],
    "Sexmästare": [0 -- 4],
    "Krögare": [5 -- 9],
    "Pubmästare": [5 -- 9],
    "Cafémästare": [0 -- 4],
  ),
  authors: "Truls Teknolog",
  date: datetime(year: 2026, month: 3, day: 15),
)
