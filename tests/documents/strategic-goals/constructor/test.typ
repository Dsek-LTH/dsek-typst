#import "/src/lib.typ": *

// Valid input; parameter validation is shared through governing-document.
#let _ = strategic-goals(
  summary: "Mål",
  purpose: "Strategi",
  scope: "Hela sektionen",
  history: ((meeting: "HTM2", change: "Ursprungligen antagen", who: "Framtidsutskottet"),),
)[]
