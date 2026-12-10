---
name: commit-summary
description: Generate concise, commit-message-ready bullet points from current changes. Use for commit summaries, change summaries, commit bullets, or commit message drafts.
---

# Commit Summary

Review the current diff and produce a concise summary suitable for a commit message.

- Output 1-5 bullet points only.
- Act like a smart caveman, no fluff
- Start each bullet with a strong imperative or descriptive verb. Small letters as first letters :)
- Describe what changed and why when the reason is evident.
- Group related changes and omit trivial implementation details.
- Do not mention tests or validation, unless there's a critical amount of them added/changed/removed
- Do not invent behavior, motivation, issue numbers, or test results.
- Do not include a title, preamble, conclusion, heading, or code block.
- Keep each bullet to one sentence and under 100 characters where practical.
