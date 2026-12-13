# Exercise 01: Stack Buffer Overflow → ret2win

**Goal:** get `win()` to run by overflowing `name` in `greet()`. Nothing calls `win()` —
you will make the CPU jump there by overwriting a saved return address on the stack.

## Enter the lab and build

```bash
./labs/pwn/lab.sh                       # from the project root; builds image on first run
cd /work/06-pwn/01-stack-overflow
make                                    # builds ./vuln (x86-64) and ./vuln-arm (ARM64)
```

## Run it

```bash
qemu-x86_64 ./vuln                      # try a short name, then 100 'A's -- what happens?
```

## Debug it

```bash
tmux                                    # split your terminal: Ctrl-b then "
# pane 1:
qemu-x86_64 -g 1234 ./vuln
# pane 2:
gdb-multiarch ./vuln -ex 'target remote :1234'
```

## Steps — try each before looking anything up

1. Run with a short name, then with 100 `A`s. Observe the crash.
2. `objdump -d -M intel vuln | less` → find `greet`. How many bytes from the start of
   `name` to the saved return address? (Read `sub rsp, ...` and the `lea` for `name`.)
3. `nm vuln | grep win` → note the address of `win`.
4. In gdb, break at the `ret` of `greet`, send your input, then `x/gx $rsp`. That 8-byte
   value is where the CPU jumps next. **You control it.**
5. Build the payload: `padding + p64(address_of_win)`. Put it in `exploit.py` (pwntools).
6. In `notes/`, draw the stack before and after, and explain **why** it worked.

## Hints (open only if stuck > 30 min)
<details><summary>Hint 1 — offset</summary>Offset = the buffer's distance to saved RBP, plus 8 bytes of saved RBP, before you reach the return address.</details>
<details><summary>Hint 2 — it reaches win() then crashes</summary>Look up "movaps stack alignment ret gadget": jump to win+1 or add one extra `ret` to realign.</details>

## Bonus
- Do it on `./vuln-arm`. Where does ARM64 keep the return address? (the `x30` / link register)
- Rebuild **with** the stack protector (drop `-fno-stack-protector`). What stops you now, and why?
