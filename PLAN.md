# Reading Plan: Offensive Security from Zero

## Context
You want to reach the top of offensive security (vuln research / exploitation), not just
web hacking. You're **new to both C and Linux**, can give this **20+ hrs/week**, and learn
best **theory-first, then practice**. This plan is a *reading curriculum*: for each stage it
says **what to read, in what order, and how to read it**, with a concrete exercise after each
chunk so the theory sticks. The hands-on lab (Docker, gdb, pwntools) from `ROADMAP.md` is
already set up and is where the "practice" half happens.

The method, every time: **read one chapter → do one exercise on it → write a short note in
`notes/` in your own words.** If you can't write the note, re-read. No passive reading.

---

## Stage 1 — Linux fluency (target: ~1.5 weeks at your pace)
You can't study anything below this until you live in a terminal.

**Read (primary):** *The Linux Command Line* by William Shotts — free PDF at linuxcommand.org.
- Order: Part 1 (shell basics) → Part 2 (configuration) → Part 4 (shell scripting).
- Skim Part 3 lightly; come back later.

**Read (reference, alongside):** `man` pages for each command as you meet it (`man ls`, `man grep`).

**Practice after reading:** OverTheWire **Bandit**, levels 0–34 (overthewire.org/wargames/bandit).
This is the single best Linux starter and doubles as your first "hacking" wargame.

**Done when:** you finish Bandit without hints, and can explain pipes, permissions, processes,
and write a 20-line bash script from memory.

---

## Stage 2 — C programming (target: ~3 weeks)
The language of memory. This is where "new to both" costs the most time, so don't rush it.

**Read (primary):** *C Programming: A Modern Approach* by K.N. King — the best teaching C book.
- Chapters in order: 1–9 (basics, functions, arrays), **11–12 (pointers — the core)**,
  13 (strings), 17 (dynamic memory / `malloc`), 20 (low-level/bits).

**Read (supplement for the "why it's dangerous" angle):** *Hacking: The Art of Exploitation*
(2nd ed.), **Chapter 0x200 only** for now — it teaches C specifically through a security lens.

**Practice after each chapter:** do that chapter's exercises in King, compiled in the lab
(`./labs/pwn/lab.sh`). Then a mini-project: write a program that reads a file and prints it
(your own `cat`), then one with a deliberate pointer bug and watch it crash in `gdb`.

**Done when:** you can draw what a pointer is, explain stack vs heap, and use `malloc`/`free`
correctly — and explain why `gets()` and `strcpy()` are unsafe.

---

## Stage 3 — How a computer actually runs code (target: ~4 weeks)
The jump from "programmer" to "someone who can break programs." This is the real foundation.

**Read (primary, the cornerstone text):** *Computer Systems: A Programmer's Perspective*
(CS:APP), Bryant & O'Hallaron.
- Chapter 1 (overview) → **Chapter 2 (data/bits)** → **Chapter 3 (machine-level / x86-64
  assembly) — the most important chapter in this whole plan, read it slowly** →
  Chapter 7 (linking, ELF) → Chapter 9 (virtual memory).

**Read (alongside, free + hands-on):** pwn.college "Computing 101" and "Assembly Crash Course"
modules (pwn.college) — short readings + auto-graded practice that mirror CS:APP ch.3.

**Practice:** CS:APP's famous labs — **Data Lab** then **Bomb Lab** (defusing a binary with
`gdb` is the perfect bridge into reversing). Plus every pwn.college assembly challenge.

**Done when:** you can read a short x86-64 function in assembly and reconstruct the C, set a
breakpoint in `gdb`, and step through memory. (ARM64 basics come later — note the differences
as you go since your Mac is ARM.)

---

## Stage 4 — Reverse engineering (target: ~3–4 weeks)
Understanding software you don't have the source to.

**Read (primary):** *Practical Malware Analysis*, Ch. 1–6 (static & dynamic analysis, x86
disassembly, the tools) — the best structured RE reading, even just for the technique.

**Read (tool guide):** the official Ghidra docs + the "Ghidra quickstart" on their site.

**Practice:** crackmes.one — solve 15–20, easiest first, each with a write-up in `notes/`.
Then the Nightmare course (guyinatuxedo.github.io/nightmare) "reversing" section.

**Done when:** you can load an unknown binary into Ghidra, find `main`, and explain what it does.

---

## Stage 5 — Binary exploitation / memory-safety bugs (target: ongoing, months)
Where you start finding and weaponizing bugs. This is the long game.

**Read (primary, free, structured):** pwn.college "Program Security" track — read each module's
notes, then do its challenges. This is better than any single book here.

**Read (book, in parallel):** *Hacking: The Art of Exploitation*, Chapter 0x300 (exploitation).

**Read (for each new technique):** Nightmare + the shellphish **how2heap** repo (heap stage).

**Practice:** your own `06-pwn/01-stack-overflow/` exercise FIRST (it's already written for you),
then picoCTF "Binary Exploitation", then pwn.college in order. Join a team on CTFtime.org.

**Done when:** you solve stack overflow → ROP → format string → basic heap challenges
unaided, and write each one up.

---

## Stage 6 — Branch out (after Stage 5 is solid)
System/AD attack (→ OSCP), fuzzing & real bug-hunting, then a specialty (kernel, browsers,
mobile, firmware). Covered in `ROADMAP.md` Phases 3–5; we'll detail the reading when you're close.

---

## The weekly rhythm (for 20+ hrs/week, theory-first)
- **Mon–Fri:** ~2–3 hrs/day. Each session = read one section → do its exercise → write the note.
- **Weekend:** one longer block for a lab/CTF challenge that combines the week's reading.
- **Always:** keep the `notes/` journal and tick boxes in `ROADMAP.md`. The write-up is the learning.

## How we start, concretely (first session)
1. Download the *Linux Command Line* PDF (free).
2. Open the lab: `./labs/pwn/lab.sh`.
3. Read Shotts Ch. 1–4, then start Bandit level 0.
4. Create `notes/2026-12-13-bandit.md` and log level 0–3 as you solve them.

## "Verification" — how you know a stage is really done
Each stage's **Done when** line is the gate. Don't advance until you can do it *without hints
and explain it in writing*. The checkpoints in `ROADMAP.md` (Bandit complete, Bomb Lab defused,
first CTF solve) are the objective proof.
