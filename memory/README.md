# Memory pack

Gives Claude Code a memory that survives between sessions, using plain files.

## What you get
- `CLAUDE.md`: a short rules file. Claude reads it at the start of every session.
- `memory/MEMORY.md`: the index. One line per memory.
- `memory/*.md`: one fact per file, with a tiny header so Claude can decide if it is relevant.

## Install (does not overwrite anything you already have)
From your project folder:

```
git clone --depth 1 https://github.com/matteopepitoperso/demystyfai-packs.git ~/.demystyfai-packs && cp -rn ~/.demystyfai-packs/memory/. .
```

`cp -rn` copies only files that do not exist yet. If you already have a `CLAUDE.md`, merge the "Memory" section by hand.

## Use it
1. Edit `CLAUDE.md` and `memory/user_profile.md` (two minutes).
2. Start `claude` in the folder. Ask: "What do you know about me from memory?"
3. When Claude gets something wrong, say "remember that". It saves a feedback memory.

## Why it works
Claude has no memory between sessions, but it can read files. The index keeps the cost low: it reads one short file, then opens only what is relevant.

## Rules we learned the hard way
- One fact per file. Big memory files rot.
- Always write the **Why**. A rule without a reason gets applied in the wrong places.
- Do not save what the code or git history already shows.
- Delete memories that turn out to be wrong.
