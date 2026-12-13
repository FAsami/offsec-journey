# S1 — The Shell  (read this, ~25 min, then do the tasks)

## What the shell is
When you open Terminal, a program starts called a **shell** (yours is `zsh`). The shell's
whole job: show a **prompt**, wait for you to type a line, run it as a command, show the
output, repeat. That's it. "Using Linux like a hacker" is really just getting fast at this loop.

A command line is usually:

```
command  -options  arguments
   ls      -l      /Users
```

- **command** = the program to run (`ls`)
- **options** (aka flags) = change how it behaves, usually start with `-` (`-l` = long format)
- **arguments** = what it acts on (`/Users`)

Spaces separate them. That's the grammar of almost everything you'll type.

## The three commands you cannot live without

### `pwd` — "print working directory"
The shell is always *sitting inside one folder*, called the **working directory**. `pwd`
tells you which one.
```
$ pwd
/Users/foysal
```

### `ls` — "list"
Shows what's in a directory.
```
$ ls              # the current directory
$ ls /Users       # a specific directory
$ ls -l           # long form: permissions, owner, size, date
$ ls -a           # include hidden files (names starting with .)
$ ls -la          # combine flags
```

### `cd` — "change directory"
Moves the working directory.
```
$ cd /Users/foysal/Developer    # go to an exact place
$ cd Developer                  # go into a subfolder of where you are
$ cd ..                         # go UP one level (.. means "parent")
$ cd ~                          # go to your home folder (~ = /Users/foysal)
$ cd                            # same thing: home
$ cd -                          # jump back to the previous directory
```

## Paths: absolute vs relative — the one idea that confuses everyone
A **path** is an address for a file or folder.

- **Absolute path** starts with `/` (the "root" of the whole system). It means the same
  thing no matter where you are: `/Users/foysal/Developer/hello-1091`.
- **Relative path** does *not* start with `/`. It's read *relative to your working
  directory*. If you're in `/Users/foysal`, then `Developer/hello-1091` points to the
  same place — but only because of where you're standing.

Three special names that show up in relative paths:
- `.`  = "here" (the current directory)
- `..` = "one level up" (the parent)
- `~`  = your home directory

So from `/Users/foysal/Developer`, the path `../Pictures` means: go up to `/Users/foysal`,
then into `Pictures` → `/Users/foysal/Pictures`.

## Getting help (you will do this constantly)
Every real command has a manual. Press `q` to quit the manual, arrow keys / space to scroll.
```
$ man ls          # full manual for ls
$ ls --help       # shorter summary (not all commands have this on macOS)
```
On a hacking box, when you meet an unknown command, `man <it>` is your first move.

## A couple of quality-of-life keys
- **↑ / ↓** — scroll through commands you already typed (don't retype, recall)
- **Tab** — autocomplete a file or command name (press twice to list options)
- **Ctrl-C** — cancel the current line / stop a running command
- **Ctrl-L** or `clear` — clear the screen

---

## ② DO — hands-on tasks (do these in Terminal now)
Work through these in order. Keep the output; you'll report some of it back to me.

1. Run `pwd`. Where does the shell start?
2. Run `ls` then `ls -la` in your home folder. What appears in the second that didn't in the first?
3. `cd` into `/Users/foysal/Developer/hello-1091` using an **absolute** path. Confirm with `pwd`.
4. From there, run `ls`. You should see the folders we made (ROADMAP.md, lessons, notes, …).
5. Now `cd ..` once and run `pwd`. Where did you land?
6. Get back into `hello-1091` using a **relative** path (not starting with `/`).
7. Run `cd ~` then `cd -`. Explain in one line what `cd -` just did.
8. Run `man ls`, scroll a little, find what `-h` (or `-lh`) does, then quit with `q`.

## ③ WRITE — your note
Create `notes/2026-12-13-S1.md` and answer, in your own words:
- What is the "working directory"?
- What's the difference between an absolute and a relative path? Give one example of each
  that points to the same folder.
- What does `..` mean?

Then come back and I'll examine you.
