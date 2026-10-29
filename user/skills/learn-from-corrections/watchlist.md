# Watchlist: any project

The corrections that the `learn-from-corrections` skill (`SKILL.md`, beside
this file) is not sure of, for a problem that can happen in any project. The
skill says what an entry holds.

- **2026-10-28: the user named two marks by the colour that they saw, and
  the answer covered one of them.** The user named the line where a pool's
  water meets its walls, and the outline of a diving board over the water,
  as one line colour. In the code they are two palette roles (`water` at
  0.7, and `subject`), which are the same colour in one palette only. The
  agent measured the first, dropped the second, and later said that no line
  in the drawing lies on the water. Why it was done that way: the agent
  matched the user's words to the names in the docs' role tables, not to
  the marks in the drawing's code; and the colour that the user called "the
  water" had no name in the palette (the drawing made it from `water` at
  0.6). Why it was not caught sooner: no check reads an answer in a
  conversation, and the agent opened the drawing only after the user
  corrected it twice. Task: `watches/tasks/2026-10-28-globe-planning/` in
  the stem talks repo (`PLAN.md`, section 14).
