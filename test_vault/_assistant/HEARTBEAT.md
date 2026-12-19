# HEARTBEAT

## Runtime Rules

- base_tick_minutes: 10
- minute cadence rule: minute-based cadences must be one of 5,10,15,20,30,60
- wake behavior: on each heartbeat wake, read `ASSISTANT.md` + this file, tighten cron cadence only when a finer minute cadence is explicitly required, run only tasks due now, then exit
- path resolution: resolve relative paths from vault root; assistant contract path is `./ASSISTANT.md` (not `./_assistant/ASSISTANT.md`)
- cron setup visibility: run `crontab -l` to view the currently installed heartbeat entry
- cron install command cache: `_assistant/CRON_INSTALL.sh` stores the latest generated install command for quick copy/paste
- logging: only write short summaries to `_assistant/Memory/Events.md` when work is done or errors occur; include references to `_assistant/logs/heartbeat-cli.log`
- section labels (for example `System Tasks`, `User Tasks`) are organizational only; scheduling behavior is defined by each task block
- mode semantics:
  - `mode: action` -> execute the task's `action:` directly
  - `mode: skill` -> resolve the skill from `_assistant/Skills/SKILLS.md`, then load and execute that skill's `SKILL.md`
  - do not report missing skill until both index and skill file path are checked

## System Tasks

### tick-maintenance
- cadence: every-10-minutes
- mode: action
- action: review recent conversations, refresh `_assistant/Memory/Working.md`, and suggest category adjustments when patterns drift

### daily-summary
- cadence: daily
- mode: skill
- skill: summarize-day
- output: day summary note + suggested updates for `_assistant/Memory/LongTerm.md`

### weekly-memory-structure-review
- cadence: weekly
- mode: action
- action: inspect current memory file contents and propose a cleaner structure when it would improve usefulness
- write_mode: suggest

## User Tasks (Template)

### example-morning-news
- cadence: daily
- at: 08:00
- mode: skill
- skill: morning-news
- output: `Daily/YYYY-MM-DD-news.md`
