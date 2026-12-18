# Learnings pack

Makes Claude get better at working with you, instead of repeating the same mistakes.

## What you get
- `docs/LEARNINGS.md`: a running log of pitfalls, rules, your tastes and process fixes.
- `.claude/skills/retro/SKILL.md`: a skill. Type `/retro` at the end of a session and Claude reviews its own misses and saves the lessons.

## Install
From your project folder:

```
git clone --depth 1 https://github.com/matteopepitoperso/demystyfai-packs.git ~/.demystyfai-packs && cp -rn ~/.demystyfai-packs/learnings/. .
```

## Use it
1. Add one line to your `CLAUDE.md`: `Read docs/LEARNINGS.md before you start.`
2. When Claude gets something wrong and you correct it, or at the end of any long session, type `/retro`.
3. Read what it saved. Delete anything wrong. The file is yours.

## Why it works
A correction in chat disappears when the session ends. A line in a file Claude reads at the start of the next session does not.
