# Report - take one section from prompts to finished

One job: help Robert answer every prompt in one section of the report.

## Inputs

- Working (this run): `src/{section}.md`, which holds the template's prompts as `*[...]*` lines and the matching proposal extracts as comments
- Reference (every run): `src/8_ksb_map.md`, for which KSBs the section covers
- Reference (every run): `../sources/robert_sweetman_capstone_project_proposal.md`, only the "KSB Reference page" table, for the pass and distinction criteria

Do NOT load: other sections, the rest of the proposal or the report template (both are already in the section file), `book/`.

## Process

1. Ask which section, if Robert hasn't said.
2. List its prompts and the KSBs tagged in its comments. Ask Robert for the evidence behind each one.
3. Robert writes the wording, because he signs the declaration in `src/9_1_apprentice.md` that this is his own work. The agent questions, points out gaps and suggests cuts.
4. Where a claim needs a source, leave `(REF: what it's for)`. Resolve each one with `REF.md` before the section is finished.
5. Delete each `*[...]*` prompt once it is answered. Leave the comments and the "End of Report" line alone.
6. Mark the KSBs the section now evidences in `src/8_ksb_map.md`.
7. Run `pwsh ./WordCount.ps1` from the repo root.

## Outputs

- the same `src/{section}.md`, edited in place. There is no `output/` folder because mdBook and `WordCount.ps1` both read `src/`.

## Check

Robert reads the section against the pass criteria for each KSB it claims, and says whether it passes.
