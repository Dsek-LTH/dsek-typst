#import "/src/lib.typ": *

#set page(width: 210mm, height: auto, margin: 20mm)

// Long messages, names and positions wrap inside their own column (#39, #45).
#author-signatures((
  (
    name: "Alex Example",
    position: "Ordförande för den mycket långa kommittén för alla möjliga och omöjliga frågor",
  ),
  (
    name: "Blair Example med ett mycket långt namn som inte får plats på en rad",
    position: "Ledamot",
  ),
  (
    name: "Casey Example",
    message: "Lund, en dag långt efter mötet, när alla andra redan hade gått hem",
  ),
))
