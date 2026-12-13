// Exercise 01: your first stack buffer overflow.
// Goal: make the program run win() even though main() never calls it.
// This is the "hello world" of binary exploitation.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void win(void) {
    puts("*** You redirected execution. Welcome to exploitation. ***");
    exit(0);
}

void greet(void) {
    char name[32];
    printf("What's your name? ");
    fflush(stdout);
    gets(name);               // gets() has no length limit -- that's the bug
    printf("Hello, %s!\n", name);
}

int main(void) {
    greet();
    puts("Normal exit.");
    return 0;
}
