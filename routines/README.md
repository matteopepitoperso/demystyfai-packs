# Routines pack

A routine is a prompt that runs by itself on a schedule. This pack gives you one useful routine (a weekly review) and the runner to schedule it.

## What you get
- `weekly-review.md`: the prompt. Plain English, editable.
- `run-routine.sh`: runs any prompt file headlessly with `claude -p`, with a tight tool allowlist and a log.

## Install
From your project folder:

```
git clone --depth 1 https://github.com/matteopepitoperso/demystyfai-packs.git ~/.demystyfai-packs && cp -rn ~/.demystyfai-packs/routines/. . && chmod +x run-routine.sh
```

## Try it once, by hand
```
./run-routine.sh weekly-review.md
```
Open `reviews/` and read the result. Edit the prompt until the output is what you would want. Do this before you schedule anything.

## Schedule it
Pick one:

- **macOS or Linux, cron:** `crontab -e`, add `0 8 * * 1 /full/path/to/run-routine.sh weekly-review.md` (Mondays 08:00).
- **macOS, launchd:** same idea with a plist, see Apple's `launchd.plist` man page.
- **Claude Code's own scheduling:** if your version offers scheduled tasks, use that and paste the prompt in.

## Safety rules
- Keep `--allowedTools` as small as you can. A routine that can only read and write one folder cannot do much damage.
- Always write results to a file you review, never straight to email or chat, until you trust it.
- Log everything. Check the log when a routine misbehaves.
