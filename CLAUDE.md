# CLAUDE.md: InterviewPrep

Rules for Claude when working in this repo.

## The owner's voice comes first
- Never rewrite the owner's answers or explanations. Fix nothing silently.
- Feedback goes in a separate block at the end of the file, headed `-- review (Claude)` (SQL) or `> **Review (Claude):**` (markdown).
- If the owner's answer is wrong, say so in the review block with the corrected version below it.

## File formats

**SQL problem** (`sql-practice/<pattern>/<short-name>.sql`), matching existing files:
```
/* Problem statement (and the pattern it drills) */
-- my answer
<query>
-- my explanation
/* ... */
-- review (Claude)
/* correctness, edge cases (NULLs, ties, duplicates), alternative approach */
```
New files use a short descriptive kebab-case name. Existing `queryN.sql` files stay as they are.

**Concept note** (`concepts/<area>/<topic>.md`): what it is, when to use it, the math in a few lines, a worked example, common interview questions, and which target role cares about it.

**Book notes** (`books/<book-slug>.md`): one file per book, a section per chapter.

## Daily log
Every `/learn` session appends to `log/YYYY-MM.md` under a `## YYYY-MM-DD` heading: what was studied, files touched, what's next.

## Commits
- One commit per session, message `learn(<area>): <what>`, e.g. `learn(sql): window functions, running totals`.
- Push to `main` after committing.
- Never force-push, never delete the owner's files.
