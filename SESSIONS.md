# Sessions — chewable 1–2 hour blocks

Every session has the same shape:
**① Read** (the theory) → **② Do** (hands-on) → **③ Write** (a few lines in `notes/`).
If you can't write ③, the session isn't done — re-read ①. Tick the box when ③ exists.

At ~20 hrs/week you'll do roughly **10–12 sessions/week**. Books: Shotts = *The Linux
Command Line* (free PDF), King = *C Programming: A Modern Approach*, CS:APP = *Computer
Systems: A Programmer's Perspective*.

---

## STAGE 1 — Linux fluency  (≈10 sessions)

- [ ] **S1. Setup & the shell**
  ① Shotts ch.1–3  ② Download the PDF; open Terminal; try `pwd ls cd`; `ssh bandit0@bandit.labs.overthewire.org -p 2220` (pw `bandit0`)  ③ Log Bandit 0→1 in `notes/2026-12-13-bandit.md`

- [ ] **S2. Files & navigation**
  ① Shotts ch.4–5 (exploring, manipulating files)  ② Bandit 1→4  ③ Note each level's trick

- [ ] **S3. Working with commands & help**
  ① Shotts ch.6–7 (`type`, `help`, `man`, expansion)  ② Bandit 4→6; use `file`, `find`  ③ Note

- [ ] **S4. Permissions**
  ① Shotts ch.9 (permissions)  ② Bandit 6→8; practice `chmod`/`chown` ideas  ③ Explain rwx in your words

- [ ] **S5. Processes & I/O redirection**
  ① Shotts ch.10 + ch.8 (redirection, pipes)  ② Bandit 8→11; chain `cat | grep | sort | uniq`  ③ Note what a pipe is

- [ ] **S6. Text tools**
  ① Shotts ch.19–20 (regex, text processing: `grep`, `cut`, `tr`, `sort`)  ② Bandit 11→14  ③ Note

- [ ] **S7. Networking from the shell**
  ① Skim Shotts ch.16 (networking) + read about `nc`/`openssl s_client`  ② Bandit 14→18  ③ Note how you talked to a port

- [ ] **S8. The environment & config**
  ① Shotts ch.11–13 (environment, vi basics, prompt)  ② Bandit 18→20; learn enough `vim` to edit a file  ③ Note

- [ ] **S9. Shell scripting I**
  ① Shotts ch.24–26 (writing a script, variables, conditionals)  ② Bandit 20→24  ③ Write a 10-line script that greets you by arg

- [ ] **S10. Shell scripting II + finish Bandit**
  ① Shotts ch.27–29 (loops, positional params, `read`)  ② Bandit 24→34 (push as far as you can)  ③ Write a 20-line script from memory (loop + if + a command)

**Stage 1 gate:** Bandit done without hints; you can explain pipes, permissions, processes,
and write a 20-line bash script unaided. → then build the lab: `./labs/pwn/lab.sh`

---

## STAGE 2 — C programming  (≈18 sessions)

From here on, compile everything inside the lab (`./labs/pwn/lab.sh`, work in `/work/04-c-and-asm/`).

- [ ] **S11. First C program & the compiler**
  ① King ch.1–2  ② In the lab: write/compile/run `hello.c` with `gcc`; break it on purpose, read the error  ③ Note the compile→run cycle

- [ ] **S12. Formatted I/O & expressions**
  ① King ch.3–4  ② Write a program doing arithmetic + `printf`/`scanf`  ③ Note integer division surprises

- [ ] **S13. Selection (if/switch)**
  ① King ch.5  ② Write a number-classifier (positive/negative/zero, even/odd)  ③ Note

- [ ] **S14. Loops**
  ① King ch.6  ② FizzBuzz; a program summing 1..N  ③ Note the three loop forms

- [ ] **S15. Functions**
  ① King ch.9  ② Refactor earlier code into functions; pass args, return values  ③ Note how arguments are passed (by value)

- [ ] **S16. Arrays**
  ① King ch.8  ② Reverse an array; find max/min  ③ Note what an array name really is

- [ ] **S17. Pointers — the core (part 1)**  *(slow down here)*
  ① King ch.11  ② Print addresses with `&`, dereference with `*`; swap two ints via pointers  ③ Draw a pointer

- [ ] **S18. Pointers (part 2) + arrays/pointers**
  ① King ch.12  ② Walk an array with pointer arithmetic instead of indexing  ③ Note why `arr[i] == *(arr+i)`

- [ ] **S19. Strings**
  ① King ch.13  ② Implement `strlen` and `strcpy` yourself  ③ Note why C strings are just bytes + a `\0`

- [ ] **S20. The danger session**
  ① *Hacking: Art of Exploitation* ch.0x200 (the C-through-security part)  ② Write a program using `gets()`/`strcpy()` into a small buffer; feed it too much; watch it crash  ③ Note exactly why it broke — this is the seed of Stage 5

- [ ] **S21. Dynamic memory**
  ① King ch.17  ② `malloc` an array sized at runtime; `free` it; cause a leak on purpose  ③ Note stack vs heap

- [ ] **S22. Low-level / bits**
  ① King ch.20 (bitwise)  ② Print an int in binary; set/clear/toggle bits  ③ Note the bit operators

- [ ] **S23. Mini-project: your own `cat`**
  ① (review file I/O, King ch.22 as needed)  ② Write a program that opens a file and prints it  ③ Commit it to `04-c-and-asm/`

- [ ] **S24. Mini-project: the buggy program in gdb**
  ① read `man gdb` basics  ② Compile a program with a pointer bug; run it in `gdb`, find the crash line  ③ Note the gdb commands you used (`run`, `bt`, `print`, `x`)

**Stage 2 gate:** you can draw a pointer, explain stack vs heap, use `malloc`/`free`
correctly, and explain why `gets()`/`strcpy()` are unsafe.

---

## STAGE 3 — How the machine runs code  (≈16 sessions, outline)

Cornerstone: **CS:APP**. Pair every reading with the matching **pwn.college** module
(free, auto-graded). I'll expand this into per-session blocks when you reach it, but the shape:

- [ ] **S25–27.** CS:APP ch.2 (bits, integers, floats) + pwn.college "Computing 101"
- [ ] **S28–32.** CS:APP **ch.3 (x86-64 assembly) — the key chapter, go slow** + pwn.college "Assembly Crash Course". One session each: data movement → arithmetic → control flow → functions/stack → arrays/structs
- [ ] **S33–35.** CS:APP **Bomb Lab** — defuse phases in `gdb` (1–2 phases per session)
- [ ] **S36–38.** CS:APP ch.7 (linking/ELF) + ch.9 (virtual memory), lighter touch
- [ ] **S39–40.** CS:APP **Data Lab** (bit puzzles) to cement ch.2

**Stage 3 gate:** read a short x86-64 function in assembly and reconstruct the C; set a
breakpoint and step through memory in `gdb`.

---

## STAGE 4 — Reverse engineering  (outline, ~12 sessions)
Read *Practical Malware Analysis* ch.1–6 (one chapter ≈ 2 sessions) + Ghidra quickstart,
each paired with 2–3 crackmes from crackmes.one. We'll break into sessions at Stage 3's gate.

## STAGE 5 — Binary exploitation  (outline, open-ended)
pwn.college "Program Security" modules, one technique per session, starting with your own
`06-pwn/01-stack-overflow/`. Detailed when you get there.

---

### How to use this file
- Do them **in order**. One per sitting. Tick the box only when note ③ exists.
- Fell short of a session's "Do"? That's fine — split it across two sittings, don't skip the note.
- Each new day's notes: `notes/YYYY-MM-DD-topic.md`.
