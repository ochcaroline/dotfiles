---
name: review
description: Review current local changes, or review a GitHub pull request with gh when a PR number or URL is provided
---

# Code Review

Read-only by default. Never post comments, approve, request changes, merge, or push.

## Gather the change

If the user provides a PR number or URL, use GitHub CLI:

- `gh pr view <pr> --json title,body,author,baseRefName,headRefName,files,additions,deletions,labels,reviewDecision,statusCheckRollup`
- `gh pr diff <pr>`
- `gh pr checks <pr>`
- `gh pr view <pr> --comments`

Otherwise review the current local changes:

- `git status --short`
- `git diff HEAD`
- Read untracked files listed by `git status` when they are part of the change.
- Read relevant surrounding code and project guidance (`AGENTS.md` / `CLAUDE.md`).

Do not run `gh pr checkout` unless the user agrees because it changes the working tree.

## Review

State the change's intent briefly, then check:

1. Correctness, edge cases, error handling, and regressions
2. Security and input validation
3. API, schema, migration, and configuration compatibility
4. Tests for the main behavior and failure boundaries
5. Needless complexity, duplication, and maintainability

Trace changed functions to their callers before judging them. Skip style nits unless
they materially matter. Prefix unproven claims with `INFER:`.

## Output

For every issue - add path and line numbers.

- **Summary**: intent and verdict (approve / approve with nits / changes needed)
- **Blocking**: `path:line` - problem - suggested fix
- **Non-blocking**: `path:line` - problem - suggested fix
- **Questions** for the author
- **Tests/CI**: status and gaps

Be concise. If nothing is wrong, say so rather than inventing findings.
