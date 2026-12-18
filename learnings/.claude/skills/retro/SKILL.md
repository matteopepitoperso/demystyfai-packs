---
name: retro
description: Run a short retrospective on the current session. Use when the user corrects Claude, types /retro, or a session ends after something had to be redone. Lists each miss, finds the root cause, turns it into a reusable check, and saves it.
---

# Retro

Goal: do not make the same mistake twice.

1. **List each miss.** Go through the conversation. A miss is a place where the user corrected you, or you had to redo work. Quote it in one line.
2. **Find the root cause.** For each miss, ask why it happened: wrong assumption, skipped check, unclear request, stale information. One sentence.
3. **Turn it into a check.** Write an instruction your future self can follow, in the imperative ("Before editing X, confirm Y"). It must be specific enough to apply without this conversation.
4. **Save it.**
   - Project facts and rules: add an entry at the top of `docs/LEARNINGS.md` (Pitfall, Rule, Taste or Process).
   - About how the user likes to work: write a `feedback` memory in `memory/` with a **Why** and a **How to apply**, and add one line to `memory/MEMORY.md`.
   - Extend an existing entry before you create a new one.
5. **Report in three lines or fewer:** what you saved, where, and the one check that matters most.

Do not invent misses. If there were none, say so and stop.
