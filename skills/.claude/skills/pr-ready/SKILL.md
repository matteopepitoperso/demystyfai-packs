---
name: pr-ready
description: Check that the current branch is ready for a pull request. Use before opening a PR or when the user says "is this ready".
---

# PR ready

Run these checks and report a verdict. Fix nothing unless asked.

1. `git status`: anything uncommitted or untracked that looks accidental?
2. `git diff main...HEAD --stat`: is the diff the size and shape the task implied? Flag unrelated files.
3. Tests: find the project's test command (package.json, Makefile, README) and run it. Report pass or fail with the failing names.
4. Leftovers: search the diff for `console.log`, `TODO`, `debugger`, commented-out code, and secrets-like strings.
5. Description: draft a PR description with **What changed**, **Why**, **How it was checked**.

Verdict format: `READY` or `NOT READY`, then a short list of what blocks it.
