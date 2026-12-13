# The Shell — Complete Reference (read this top to bottom, then practice)

This is the ONLY file you need for Session 1. Ignore ROADMAP/PLAN/BOOKS/CERTS for now —
those are the map; this is the first step. Everything here has a worked example with its
answer shown. Read it all, try the examples as you go, and when you reach the end you'll be
ready to practice. Examples use Kali paths (home = `/home/sami`).

---

## 1. What the shell is

When you open a terminal, a program called the **shell** runs. Yours shows a prompt like:

```
┌──(sami㉿kali)-[~]
└─$
```

That `[~]` is telling you **where you are** (`~` = home). The shell's whole job is a loop:

1. show the prompt
2. you type a command and press Enter
3. it runs the command
4. it shows the output
5. repeat

That's it. "Using Linux" is just getting fluent at this loop.

---

## 2. The anatomy of a command

Every command is words separated by spaces:

```
   ls      -l       /etc
   │        │         │
command  option   argument
```

- **command** — the program to run (`ls`)
- **option** (aka flag/switch) — changes *how* it behaves; usually starts with `-` (`-l`)
- **argument** — *what* it acts on (`/etc`)

You can stack options and give several arguments:

```
ls -l -a /etc /home        # two options, two arguments
ls -la /etc /home          # same thing — single-letter options combine after one dash
```

**Example:**
```
$ ls -la /home
total 12
drwxr-xr-x  3 root  root  4096 Dec 13 10:00 .
drwxr-xr-x 18 root  root  4096 Dec 13 09:00 ..
drwx------  5 sami  sami  4096 Dec 13 10:30 sami
```
Here `ls` is the command, `-la` the options, `/home` the argument. The output lists what's
inside `/home`.

---

## 3. "Where am I?" — `pwd`

`pwd` = **p**rint **w**orking **d**irectory. The shell is always "sitting inside" exactly
one folder, called the **working directory** (or current directory). `pwd` tells you which.

```
$ pwd
/home/sami
```

You are always *somewhere*. Commands that don't name a full path act relative to here.

---

## 4. "What's here?" — `ls`

`ls` = **l**i**s**t. Shows what's in a directory.

```
$ ls                 # list the current directory
Desktop  Downloads  Documents

$ ls /etc            # list a specific directory
passwd  hosts  ssh  ...

$ ls file.txt        # if you name a file, it just shows that file
file.txt
```

### The `ls` flags worth knowing (each with what it does)

| Flag | Effect | Example |
|---|---|---|
| `-l` | **long** format: permissions, owner, size, date, one per line | `ls -l` |
| `-a` | **all**, including hidden files (names starting with `.`) AND `.` and `..` | `ls -a` |
| `-A` | **almost all** — hidden files but NOT `.` and `..` | `ls -A` |
| `-h` | **human** sizes (K/M/G instead of raw bytes) — use WITH `-l` | `ls -lh` |
| `-t` | sort by **time**, newest first | `ls -lt` |
| `-r` | **reverse** the sort order | `ls -ltr` (oldest last→ newest last) |
| `-R` | **recursive** — list subfolders too, all the way down | `ls -R` |
| `-d` | the directory **itself**, not its contents | `ls -d .` |
| `-F` | append a type marker: `/` dir, `*` executable, `@` symlink | `ls -F` |

### Hidden files, and `-a` vs `-A` (a classic detail)

A file whose name starts with `.` is **hidden** — `ls` skips it unless you ask. These are
usually config files (`.bashrc`, `.ssh`).

```
$ ls             # hidden files not shown
Desktop  Downloads

$ ls -a          # -a shows hidden files PLUS the . and .. entries
.  ..  .bashrc  .ssh  Desktop  Downloads

$ ls -A          # -A shows hidden files but HIDES the . and .. entries
.bashrc  .ssh  Desktop  Downloads
```

The ONLY difference between `-a` and `-A`: whether `.` and `..` appear. That's it.

### `-d` — the one that surprises people

Normally `ls <dir>` shows the dir's *contents*. `-d` makes it show the *directory itself*:

```
$ ls .           # contents of current dir
Desktop  Downloads  Documents

$ ls -d .        # the current dir itself — just one entry: "."
.

$ ls -ld /home   # VERY common combo: see a directory's OWN permissions, not its contents
drwxr-xr-x 18 root root 4096 Dec 13 09:00 /home
```

`ls -ld <dir>` is how you check a folder's permissions. Remember it.

---

## 5. "Move" — `cd`

`cd` = **c**hange **d**irectory. Moves your working directory.

```
$ cd /etc              # go to an exact (absolute) place
$ cd Downloads         # go INTO a subfolder of where you are (relative)
$ cd ..                # go UP one level (to the parent)
$ cd ../..             # go up TWO levels (each .. is one level — COUNT them)
$ cd ~                 # go home (/home/sami)
$ cd                   # bare cd — also goes home
$ cd -                 # go to the PREVIOUS directory you were in (a toggle)
```

### Three ways to say "home" (all identical)

```
cd        →  /home/sami
cd ~      →  /home/sami
cd $HOME  →  /home/sami
```

### `cd -` is the odd one out — it means "where I just was"

```
$ pwd
/home/sami
$ cd /etc
$ cd -           # cd - PRINTS the directory it returns to (plain cd is silent)
/home/sami
$ pwd
/home/sami       # back home — "-" is the PREVIOUS dir, NOT home
```

Run `cd -` twice and you bounce back and forth. It is NOT "go home" — a common mix-up.

### Counting levels (the #1 beginner slip)

Each `..` is **one** level. Starting from `/home/sami/projects/web`:

```
cd ..      → /home/sami/projects       (up 1)
cd ../..   → /home/sami                (up 2)
cd ../../.. → /home                    (up 3)
```

Count the `..`s, not "roughly up a bit."

---

## 6. Paths — the idea everything rests on

A **path** is an address for a file or folder. There are two kinds.

### Absolute path — starts with `/`
Reads from the **root** of the whole system (`/`). Means the same thing no matter where
you're standing.

```
/home/sami/Downloads/report.pdf
/etc/passwd
/
```

### Relative path — does NOT start with `/`
Reads from your **current working directory**. Its meaning depends on where you are.

```
# If you are in /home/sami:
Downloads              →  /home/sami/Downloads
Downloads/report.pdf   →  /home/sami/Downloads/report.pdf

# The SAME folder, two ways to name it:
cd /home/sami/Downloads     # absolute — works from anywhere
cd Downloads                # relative — only works when you're in /home/sami
```

This is why `cd Downloads` works from home but fails from `/etc` — there's no `Downloads`
inside `/etc`. The relative path is resolved against wherever you currently are.

### The special names

| Name | Means | Example from `/home/sami` |
|---|---|---|
| `.` | here (current directory) | `./report.pdf` = `/home/sami/report.pdf` |
| `..` | parent (one level up) | `..` = `/home` |
| `~` | your home directory | `~` = `/home/sami` |
| `/` | root (top of everything) | `/` = the very top |

### How a path is resolved — one piece at a time

The system walks the path left to right, component by component. This is why "silly"
round-trips are perfectly legal:

```
/etc/../etc
  /etc   → go into /etc
  ..     → back up to /
  etc    → into /etc again
= /etc           # resolves fine, no error
```

```
./././           → stay, stay, stay = no movement at all
```

### `./program` — why you need the `./`

To run a program sitting in your current folder, you type `./program`, not just `program`:

```
$ ls
exploit.py
$ exploit.py          # ERROR: command not found
$ ./exploit.py        # works — "./" says "the one right here"
```

Linux does **not** search your current directory for commands by default (a security
decision — stops a malicious `ls` dropped in a folder from running when you type `ls`).
You'll hit this the first time you compile C: `vuln` fails, `./vuln` runs.

### 🔒 Your first security concept — directory traversal

`..` is harmless when you type it. But a program that builds a path from *user input*
without removing `..` can be tricked into climbing out of where it should stay:

```
A web app serves files from /var/www/files/ like this:
    /var/www/files/ + <what you ask for>

Ask for "report.pdf"            → /var/www/files/report.pdf      (fine)
Ask for "../../../etc/passwd"   → /var/www/files/../../../etc/passwd
                                = /etc/passwd                     (the password file!)
```

Same `..` you just learned, weaponized. This is one of the most common real vulnerabilities,
and you now understand *exactly* why it works.

---

## 7. Getting help (you'll do this constantly)

```
man ls          # the full manual for ls. Scroll with arrows/space, QUIT with q
ls --help       # a shorter summary (not every command has it)
whatis ls       # one-line description
type cd         # tells you what a command IS (builtin, program, alias)
```

Inside `man`, press `/` then type a word to **search** (e.g. `/sort`), `n` for next match,
`q` to quit. When you meet an unknown command on any box, `man <it>` is your first move.

---

## 8. Quality-of-life keys (use these from day one)

| Key | Does |
|---|---|
| `↑` / `↓` | scroll through past commands — recall, don't retype |
| `Tab` | autocomplete a file/command name (press twice to list options) |
| `Ctrl-C` | cancel the current line / stop a running command |
| `Ctrl-L` | clear the screen (same as `clear`) |
| `Ctrl-A` / `Ctrl-E` | jump to start / end of the line |
| `Ctrl-R` | search your command history (type part of an old command) |

---

## 9. Common mistakes (so you recognize them)

- **Miscounting `..`** — `../..` is two levels, not one.
- **Thinking `cd -` goes home** — it goes to the *previous* directory.
- **Forgetting `./`** — `program` fails, `./program` works for local executables.
- **Spaces in names** — `mkdir my notes` makes TWO folders (`my` and `notes`). To make one:
  `mkdir "my notes"` or `mkdir my\ notes`. Spaces separate arguments unless quoted/escaped.
- **Mixing absolute and relative** — if a relative path "doesn't exist," check where you are
  with `pwd` first.

---

## 10. One-page cheat sheet

```
pwd                 where am I
ls                  what's here
ls -la              long + hidden
ls -lh              long + human sizes
ls -ltr             long, oldest→newest
ls -ld DIR          a directory's OWN info (permissions)
cd DIR              move into DIR
cd ..               up one level
cd ../..            up two levels
cd                  home
cd ~                home
cd -                previous directory (toggle)
.                   here        ..  parent      ~  home       /  root
./prog              run prog in current dir
man CMD             manual (q to quit, / to search)
TAB                 autocomplete       ↑  recall      Ctrl-C  cancel
```

---

## When you finish reading

Try each example above in your Kali terminal as you go — don't just read them, *run* them
and watch. When you've read the whole thing and run the examples, tell me **"done reading"**
and we'll do a short, friendly check (not a brutal quiz) to confirm it stuck. No rush.
```
```
