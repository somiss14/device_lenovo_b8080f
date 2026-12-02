/* b8080f debug shim: stderr -> /dev/kmsg, then exec real binary argv[1..] */
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
int main(int argc, char **argv) {
    int fd = open("/dev/kmsg", O_WRONLY | O_CLOEXEC);
    if (fd >= 0) { dup2(fd, 2); }
    if (argc < 2) { fprintf(stderr, "SHIM no-args\n"); return 1; }
    fprintf(stderr, "SHIM exec %s\n", argv[1]);
    execv(argv[1], &argv[1]);
    fprintf(stderr, "SHIM execv FAILED %s\n", argv[1]);
    return 127;
}
