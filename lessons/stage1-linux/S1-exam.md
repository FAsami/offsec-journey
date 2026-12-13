# S1 EXAM — "like a pro" edition

Rule: for every "predict" item, **write your exact predicted output FIRST**, then run it,
then mark ✅/❌ and explain any miss. A pro is judged on the predictions, not the reruns.
Pass bar: all of Section 1 correct, and you can justify every answer in Sections 2–4.

---

## Section 1 — Predict the EXACT output (no running until you've written a guess)

Assume you start each item fresh from `/Users/foysal/Developer/hello-1091`.

1. ```
   cd ../.. ; pwd
   ```
2. ```
   cd /tmp && cd - && pwd
   ```
   (what does `cd -` print to the screen, AND what does `pwd` then show? they differ)
3. ```
   cd ; pwd
   ```
   (bare `cd`, no argument — exactly where do you land?)
4. ```
   cd hello-1091/../hello-1091 ; pwd
   ```
   (run from the Developer folder — does this error, or resolve?)
5. ```
   cd ./././ ; pwd
   ```
6. What is the difference in output between these two, run from your home folder:
   ```
   ls Developer
   ls Developer/
   ```
7. These three — do they print the same thing? If not, how does each differ?
   ```
   ls
   ls .
   ls -d .
   ```

## Section 2 — Gotchas pros never miss

8. You make a folder literally named `my notes` (with a space):
   ```
   mkdir my notes
   ```
   How many folders did that just create, and what are their names? Why? Now write the
   **correct** command to make a single folder named `my notes`. (Two different correct ways.)

9. `ls` vs `ls -a` vs `ls -A` — what's the precise difference between `-a` and `-A`?
   (Use `man ls` to find it. This is a classic interview-level detail.)

10. After any command, run `echo $?`. What is `$?`, what does `0` mean, and what would a
    non-zero value mean? Make `$?` show a non-zero number on purpose and explain how.

11. `.` and `..` show up in `ls -a` as entries. Are they real files, fake display tricks,
    or something else? What are they, actually?

## Section 3 — Define with precision (no hand-waving)

12. Define "working directory" in one sentence that would satisfy a pedant.
13. A path starts with `/`. In one word, what is that leading `/` called, and what lives there?
14. Explain why `cd Developer` works from your home folder but fails from `/tmp`.
    Use the words "relative" and "working directory" correctly.
15. `~`, `~/`, and `$HOME` — are they identical? When would `~` NOT expand?

## Section 4 — Find it yourself (the real skill: using `man`)

16. Using only `man ls`, find the flag that lists files **sorted by modification time, newest
    first**. Write the exact `ls` command and show it works.
17. Using `man ls`, find how to show file sizes in **human-readable** form (K/M/G instead of
    bytes). Which flag? Now combine it with long format in one invocation.
18. There's a flag that appends a `/` after directory names and `*` after executables so you
    can tell types at a glance. Find it in `man ls`.

## Section 5 — The trap (gets everyone once)

19. Predict, from `/Users/foysal/Developer/hello-1091`:
    ```
    cd ..
    cd Hello-1091
    ```
    What happens on the second command, and **why**? (Hint: think about one specific property
    of the filesystem that most beginners assume works the other way.)

---

### How to submit
Paste your predictions + results for Section 1, and your answers for 2–5, into chat. I'll
grade hard — any imprecise wording gets challenged. When you pass, we commit `S1 ✅` and move on.
