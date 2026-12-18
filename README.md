# demystify.ai packs

Small folders of plain text files that make Claude Code (and other AI coding tools that read project files) work better for you: a memory that survives between sessions, routines that run on a schedule, skills for repeatable jobs, and a learnings log that stops the same mistake twice.

Nothing here runs by itself. Every pack is Markdown and a few shell lines you can read in two minutes. **Read before you run: that is the point.**

| Pack | What it gives you | Time |
|---|---|---|
| [`memory`](memory) | A rules file, an index and one-fact-per-file memories, so Claude remembers you | 2 min |
| [`routines`](routines) | A weekly review prompt plus a safe headless runner | 10 min |
| [`learnings`](learnings) | A learnings log and a `/retro` skill | 3 min |
| [`skills`](skills) | Two starter skills (`explain-it`, `pr-ready`) and how to write your own | 2 min |

## Install one pack

From your project folder (replace `memory` with the pack you want):

```
git clone --depth 1 https://github.com/matteopepitoperso/demystyfai-packs.git ~/.demystyfai-packs && cp -rn ~/.demystyfai-packs/memory/. .
```

`cp -rn` only copies files that do not exist yet, so it never overwrites your own. If the clone folder already exists, run `git -C ~/.demystyfai-packs pull` instead of the clone.

Each pack folder has its own README with what to edit first.

## Where these come from

They are the working files behind [demystify.ai](https://demystyfai.com): a guided install for Claude Code and friends, tested one-prompt builds, and a weekly AI newsletter. This repository is a read-only mirror of the `packs/` folder of the source repository: improvements land there and are copied here automatically, so please open an issue here rather than a pull request.

## Licence

MIT, see [LICENSE](LICENSE). Use them, change them, share them.

Not affiliated with, endorsed by, or sponsored by Anthropic. Claude and Claude Code are trademarks of Anthropic.
