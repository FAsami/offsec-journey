# Offensive Security — Learning Journal

My path from zero to vulnerability research. Everything is tracked in git so the commit
history is the progress log.

## Map of this repo
| File / folder | What it is |
|---|---|
| `BOOKS.md` | The full reading list, ordered by stage (★ = core) |
| `ROADMAP.md` | The long-term 5-phase view with checkpoints |
| `PLAN.md` | The reading curriculum (what/how to read per stage) |
| `SESSIONS.md` | Chewable 1–2 hr sessions, ticked off as I go ← **daily driver** |
| `lessons/` | The actual reading, delivered session by session |
| `notes/` | My write-ups, one file per session/topic (the real learning) |
| `labs/pwn/` | Docker exploitation lab (`./labs/pwn/lab.sh` to enter) |
| `01-…` → `06-pwn/` | Per-topic working folders (code, exercises) |

## How I track progress
- One **commit per study session**, message like `progress: S3 done — Linux permissions`.
- Tick the box in `SESSIONS.md` only when the session's note exists in `notes/`.
- `git log --oneline` = my timeline. `git log --since="1 week ago"` = this week's work.

## The one rule
Only ever test systems I own or am explicitly authorized to test (my lab, CTFs,
authorized bug-bounty programs). Everything here is legal practice.
