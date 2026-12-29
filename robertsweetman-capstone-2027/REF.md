# References - turn one REF: marker into a proper reference

One job: replace one `(REF: ...)` marker with a citation and a full reference.

## Inputs

- Working (this run): `src/{section}.md`, the sentence with the marker
- Working (this run): the source URL, from Robert
- Reference (every run): `src/6_references.md`, the existing list

## Process

1. If there is no URL, or the page won't open, stop and ask Robert.
2. Take the author, year and title from the page itself. If one is missing, say so. Never guess.
3. Format it as Harvard (Cite Them Right), like this:
   - in the text: (Fowler, 2024)
   - in the list: Fowler, M. (2024) *Strangler Fig*. Available at: https://martinfowler.com/bliki/StranglerFigApplication.html (Accessed: 29 December 2026).
4. If the source is already in the list, reuse it.

## Outputs

- the citation, replacing the marker in `src/{section}.md`
- the full reference in `src/6_references.md`, alphabetical by author, above "End of Report"

## Check

Robert opens the link and confirms it supports the sentence. If unsure of the format, he compares it with MyBib.
