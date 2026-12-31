// Regression test for https://github.com/Dsek-LTH/dsek-typst/issues/21.

#import "/src/lib.typ": *

#show list: fmt.agenda-fmt

- [Decision] Approval of Agenda
  + #link("https://www.dsek.se/documents?type=SRD-meeting")[TEST]
- [Decision] Approval of Last Meeting Protocol
  + #link("https://www.dsek.se/documents?type=SRD-meeting")[This text should not say "TEST"]
