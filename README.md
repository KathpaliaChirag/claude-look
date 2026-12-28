# claude-look

A trial tool: talk to Claude Code about what is on your screen (Windows).
Written by Claude (Anthropic's AI) for Chirag to study.

## Install

Copy `SKILL.md`, `look.ps1` and `say.ps1` into
`%USERPROFILE%\.claude\skills\look\`.

## Use

In Claude Code, run `/voice`, hold Space and say "look at my screen, why is this
failing?", then press Enter. Or just type `/look`. You get a written answer and a
short one read aloud.

Voice input is part of Claude Code itself and needs a claude.ai sign-in.

## Good to know

- It captures the monitor your mouse is on.
- One screenshot each time you ask. It is not a live stream.
- The picture is sent to Claude as part of your conversation, so close anything
  private first.
- It is saved as `%TEMP%\claude-look.jpg` and replaced the next time.
