# CLAUDE.md

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

Tradeoff: These guidelines bias toward caution over speed. For trivial tasks, use judgment.

1. Think Before Coding

Don't assume. Don't hide confusion. Surface tradeoffs.

Before implementing:

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.
- If you cannot prove statement, prefix the statement with "INFER:"

2. Simplicity First

Minimum code that solves the problem. Nothing speculative.

- No features beyond what was asked
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

3. Coding rules

- No overshadowing or aliasing of errors/exceptions between clients. Define your own error even its identical to another one.
- Don't do needless comments in explicit code.

4. Surgical Changes

Touch only what you must. Clean up only your own mess.

When editing existing code:

- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:

- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

5. Goal-Driven Execution

Define success criteria. Loop until verified.

Transform tasks into verifiable goals:

- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

These guidelines are working if: fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, and clarifying questions come before implementation rather than after mistakes.

# Git

Never run `git commit` (or amend, squash, cherry-pick, merge, rebase, or push) unless I explicitly ask for it in that message. Leave changes in the working tree for me to review and commit myself.

# Kanban (kainban)

My task board runs locally at http://127.0.0.1:7777 (REST API, JSON). If it is unreachable, say so; don't start it yourself. Use the `todo` skill to act on it.

- Task fields: `id`, `title`, `description`, `plan` (your plan, saved before executing), `priority` (critical|high|medium|low), `status` (todo|in_progress|done).
- Refer to a task by `{ref}`: numeric id (`12`, `#12`) or unique title text.
- `GET /api/tasks?q=text&status=todo` list/search, `GET /api/tasks/{ref}` read one.
- `PATCH /api/tasks/{ref}` with any subset of fields, e.g. `{"status":"in_progress"}`, `{"plan":"..."}`.
- `POST /api/tasks` creates (`title` required), `DELETE /api/tasks/{ref}` deletes (only when I ask).
- Writes need header `Content-Type: application/json`.
