---
description: Log a study session, write it up, commit and push
argument-hint: what you studied (free text, paste queries or notes)
---

The owner just studied: $ARGUMENTS

1. Read `CLAUDE.md` for formats and rules.
2. Work out which area(s) this belongs to: `sql-practice/`, `concepts/<area>/`, `books/`, or `companies/<role>/`.
3. Save the owner's material in their own words. For SQL, check the query for correctness and add a `-- review (Claude)` block. For concepts, fill gaps in the note but mark additions as Claude's.
4. Add 1 to 3 follow-up practice problems for the weakest spot you saw, unsolved, in the same folder.
5. Tick off any matching item in the relevant `README.md` checklist (`concepts/*`, `companies/*`).
6. Append today's entry to `log/YYYY-MM.md`.
7. Show the owner a short summary of what changed and the review notes, then commit (`learn(<area>): <what>`) and push.

If nothing was given in $ARGUMENTS, ask what they studied today.
