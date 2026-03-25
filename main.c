#include <stdio.h>
#include <unistd.h>

int main() {
    printf("[start] will segfault after 60s...\n");
    fflush(stdout);

    sleep(60);

    printf("[crash] segfault now\n");
    fflush(stdout);

    int *p = NULL;
    *p = 42; // SIGSEGV

    return 0;
}
