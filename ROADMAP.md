# Roadmap: Toward the Top of Offensive Security

"The top" means people who **find vulnerabilities nobody knew existed**, write reliable
proofs-of-concept for them, and are recognized for it: CVEs, Pwn2Own, top CTF teams,
published research. Tools don't get you there. Deep understanding does.

Realistic timeline with consistent daily practice: **3–5+ years**. No shortcuts, but a right order.

---

## Rules of the path

1. **Build before you break.** Write a C program before analyzing a vulnerable one.
2. **Never copy a technique you can't rewrite from scratch.**
3. **Write up everything** in `notes/`. If you can't explain it, you don't understand it.
4. **Practice daily.** One hour every day beats ten hours on Sunday.
5. **Legal only.** Your own lab, CTFs, authorized bug-bounty programs. Always. No exceptions.

---

## Phase 0: Foundations (months 0–3)

- [ ] Linux CLI fluency: pipes, permissions, processes, `/proc`, bash scripting
- [ ] C: pointers, arrays, structs, `malloc`/`free`, strings and why they're dangerous
- [ ] Python: sockets, `struct`, bytes vs str, automating tasks
- [ ] Networking: OSI/TCP-IP; write a TCP client/server in C *and* Python
- [ ] Git; a fast editor (vim/neovim recommended inside the lab)

**Checkpoint:** OverTheWire *Bandit*, all levels; write a port scanner in Python from scratch.

## Phase 1: How machines really work (months 3–6)

- [ ] x86-64 assembly: registers, stack, `call`/`ret`, System V calling convention
- [ ] ARM64 basics too (your Mac, phones, IoT all run it)
- [ ] How a program runs: ELF format, loader, sections, PLT/GOT, dynamic linking
- [ ] Debugging with gdb (+GEF): breakpoints, examine memory, step through assembly
- [ ] OS concepts: virtual memory, syscalls, processes vs threads, kernel vs user space

**Checkpoint:** read a small function in assembly, reconstruct its C source.
Book: *Computer Systems: A Programmer's Perspective* (CS:APP), ch. 1–3, 7, 9.

## Phase 2: Reverse engineering + memory-safety bugs (months 6–12)

- [ ] Ghidra: decompile, rename, retype, script
- [ ] crackmes.one: 20 crackmes solved, each with a write-up
- [ ] Stack overflows → return-oriented programming (ROP)
- [ ] Format-string bugs
- [ ] Mitigations and how they change the game: NX, stack canaries, ASLR, PIE, RELRO
- [ ] pwntools fluency

**Checkpoint:** pwn.college "Program Security" modules; picoCTF binary category solved;
first CTF with a team.

## Phase 3: Systems & network attack (parallel, months 6–15)

- [ ] Linux privilege escalation (SUID, capabilities, cron, kernel)
- [ ] Windows internals + privilege escalation basics
- [ ] Active Directory: Kerberos, NTLM, delegation, ADCS, BloodHound
- [ ] Pivoting, tunneling, C2 concepts
- [ ] Hack The Box: 50+ machines, a write-up for each

**Checkpoint:** OSCP (industry baseline). Later options: OSEP / CRTO.

## Phase 4: Advanced exploitation (year 2)

- [ ] Heap internals (glibc malloc: tcache, bins) and the classic how2heap techniques
- [ ] Use-after-free, double-free, type confusion
- [ ] Fuzzing: AFL++, libFuzzer, writing harnesses
- [ ] Windows exploitation basics
- [ ] Browser / JS-engine internals *(only if you want to go there)*

**Checkpoint:** how2heap fully understood; find your first real bug by fuzzing open-source software.
Cert options: OSED → OSEE (among the hardest that exist).

## Phase 5: Research level (year 3+)

- [ ] Pick a specialty and go deep: kernel, browsers, mobile, hypervisors, embedded/firmware, cloud, or red-team tradecraft
- [ ] Audit real code: read patch diffs ("1-day" analysis), then hunt originals
- [ ] Report responsibly → **CVEs** and bounty payouts
- [ ] Publish: blog posts, conference talks (DEF CON, Black Hat, OffensiveCon)
- [ ] Compete: DEF CON CTF quals, Pwn2Own

**Checkpoint:** your name on a CVE. Then more.

---

## Core resources (free first)

| Resource | For |
|---|---|
| pwn.college | Best free structured path, zero to advanced |
| OverTheWire (Bandit, Narnia, Behemoth) | Linux + early exploitation |
| picoCTF | Beginner CTF in every category |
| Nightmare (guyinatuxedo) | Binary exploitation via CTF challenges |
| how2heap (shellphish) | Heap techniques |
| Hack The Box / TryHackMe | Full machines + Active Directory |
| CTFtime.org | Find CTFs and teams |
| LiveOverflow (YouTube) | Mindset and explanations |
| *Hacking: The Art of Exploitation* | Classic exploitation book |
| *Practical Malware Analysis* | Reverse engineering on real samples |

## Progress log

| Date | What I did | What I learned |
|---|---|---|
| 2026-12-13 | Set up lab | |
