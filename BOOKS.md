# The Booklist — full path from zero to vulnerability research

Read **in this order**. Don't buy them all now — get each as you reach its stage, or you'll
drown. ★ = core (read it). ○ = optional/reference (dip in as needed). 🆓 = free & legal online.

---

## STAGE 1 — Linux fluency
- ★ 🆓 **The Linux Command Line** — William Shotts. (linuxcommand.org/tlcl.php)
  The one book. Read Parts 1, 2, 4. *This is your whole Stage 1.*
- ○ 🆓 **Bash manual / "Bash Guide for Beginners"** (tldp.org) — reference for scripting.

## STAGE 2 — C programming
- ★ **C Programming: A Modern Approach** — K.N. King (2nd ed.).
  The best teaching C book. Slow, thorough, great exercises. Chapters 1–13, 17, 20, 22.
- ○ **The C Programming Language** — Kernighan & Ritchie ("K&R"). Terse classic; read *after*
  King as a second pass, not first.
- ○ 🆓 **Beej's Guide to C Programming** (beej.us) — free, friendly, good for pointers.

## STAGE 3 — How the machine runs code (the real foundation)
- ★ **Computer Systems: A Programmer's Perspective** (CS:APP) — Bryant & O'Hallaron.
  The cornerstone. Ch. 1–3 (esp. 3: x86-64 assembly), 7, 9. Has the famous Bomb/Data labs.
- ○ 🆓 **Programming from the Ground Up** — Jonathan Bartlett (free PDF). Gentle assembly intro
  if CS:APP ch.3 feels steep.
- ○ **The Art of 64-Bit Assembly** — Randall Hyde. Deep x86-64 reference if you want more asm.

## STAGE 4 — Reverse engineering
- ★ **Practical Malware Analysis** — Sikorski & Honig. Best structured RE book; ch. 1–6 teach
  the method (static/dynamic analysis, disassembly) even if you never touch real malware.
- ★ **The Ghidra Book** — Chris Eagle & Kara Nance. The tool you'll actually use (free tool).
- ○ **Practical Binary Analysis** — Dennis Andriesse. Deeper on ELF, disassembly internals, instrumentation.
- ○ **Reversing: Secrets of Reverse Engineering** — Eldad Eilam. Older, still good for mindset.

## STAGE 5 — Binary exploitation (the heart of "going deep")
- ★ **Hacking: The Art of Exploitation** (2nd ed.) — Jon Erickson. The classic. Teaches C,
  assembly, and exploitation together. Read ch. 0x200 (C) in Stage 2, ch. 0x300+ here.
- ★ 🆓 **Nightmare** — guyinatuxedo.github.io/nightmare. Free CTF-based exploitation course.
- ★ 🆓 **pwn.college** — not a book, but your primary structured path. Use it throughout 3–5.
- ○ **The Shellcoder's Handbook** — Anley et al. Older but foundational for exploit technique.
- ○ 🆓 **how2heap** — github.com/shellphish/how2heap. The reference for heap exploitation.

## STAGE 6 — Specialize (pick ONE lane when you get here)

**Pentest / red team / Active Directory**
- ★ **The Hacker Playbook 3** — Peter Kim. Practical engagement flow.
- ★ **Penetration Testing** — Georgia Weidman. Great all-rounder; good OSCP prep.
- ○ 🆓 **PayloadsAllTheThings** + **HackTricks** (book.hacktricks.xyz) — the field reference wikis.

**Web (don't skip entirely — it's half of real bug bounty money)**
- ★ **The Web Application Hacker's Handbook** — Stuttard & Pinto. The web bible.
- ★ 🆓 **OWASP Testing Guide** + **PortSwigger Web Security Academy** (free, excellent).
- ○ **Real-World Bug Hunting** — Peter Yaworski. How bounty hunters actually find bugs.

**Windows internals & exploitation**
- ★ **Windows Internals** (Parts 1–2) — Russinovich et al. The definitive reference.
- ○ **Rootkits and Bootkits** — Matrosov et al.

**OS / kernel**
- ★ **Operating Systems: Three Easy Pieces** 🆓 (ostep.org) — read for the mental model.
- ○ **A Guide to Kernel Exploitation** — Perla & Oldani.

**Networking (fills the gaps under everything)**
- ★ **Computer Networking: A Top-Down Approach** — Kurose & Ross.
- ○ **TCP/IP Illustrated, Vol. 1** — Stevens. Deep reference.

**Cryptography (you'll need the real thing eventually)**
- ★ **Serious Cryptography** — Jean-Philippe Aumasson. Modern, readable, practical.
- ○ 🆓 **Cryptopals Challenges** (cryptopals.com) — learn crypto by breaking it.

---

## The mindset books (read any time — they change how you think)
- ★ **The Tangled Web** — Michał Zalewski. How the web is actually (in)secure.
- ○ **Countdown to Zero Day** — Kim Zetter. Stuxnet; what real nation-state 0-day looks like.
- ○ **The Cuckoo's Egg** — Clifford Stoll. The original hacker-hunt story. Pure motivation.

---

## The honest path to success (what actually gets you to the top)
Books are ~30% of it. The other 70%:

1. **Do every exercise.** A book read without its labs is entertainment, not training.
2. **Write-ups.** After every machine/challenge, write how you solved it. Public blog ideally.
3. **CTFs, weekly.** Join a team on CTFtime.org. Fastest skill growth there is.
4. **Certs as checkpoints, not goals:** eJPT (early) → **OSCP** (the standard) → OSED (exploit
   dev) → OSEE (elite). Each forces a skill level. Employers know them.
5. **Read other people's exploits & CVE write-ups** until you can rewrite them from scratch.
6. **Pick a lane in year 2–3** and go deep. Generalists are fine; researchers are specialists.
7. **Find real bugs.** Fuzz open-source software → report → get CVEs. That's the proof you've arrived.
8. **Consistency > intensity.** 1–2 focused hours daily for years beats sporadic marathons.

Timeline, honestly: **employable in ~1–1.5 years** of serious daily work (OSCP-level),
**research-capable in 3–5+**. The booklist is the map; the terminal is where you walk it.
