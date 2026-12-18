# Starter skills pack

Skills are small instruction files Claude loads when they match what you ask. Two useful ones to start, and a template for your own.

## What you get
- `explain-it`: plain-English explanations of files, errors and commands. Great for beginners and for reading code you did not write.
- `pr-ready`: a pre-flight check before you open a pull request.

## Install
From your project folder:

```
git clone --depth 1 https://github.com/matteopepitoperso/demystyfai-packs.git ~/.demystyfai-packs && cp -rn ~/.demystyfai-packs/skills/. .
```

Skills live in `.claude/skills/<name>/SKILL.md`. Start Claude and ask: "explain what package.json does".

## Write your own
A skill is a folder with a `SKILL.md`. The top block (between the `---` lines) has a `name` and a `description`. The description is the important part: it tells Claude **when** to use the skill. Write it as "Use when ...". Then write the steps in plain language.

Good skills are short, have a clear trigger, and end with a defined output.
