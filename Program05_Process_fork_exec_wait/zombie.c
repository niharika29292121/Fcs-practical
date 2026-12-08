#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

/* Demonstrates a zombie: the child exits but the parent does not call wait().
   NOTE: this file is reconstructed from the output shown in Output 5.4 of the
   practical file (the original listing was not printed in the PDF). */
int main()
{
    setbuf(stdout, NULL);
    pid_t pid = fork();

    if (pid > 0) {
        printf("Parent (PID %d) sleeping, not calling wait()\n", getpid());
        sleep(30);              /* child stays a zombie during this time */
    } else if (pid == 0) {
        printf("Child  (PID %d) exiting now\n", getpid());
        exit(0);
    } else {
        perror("fork failed");
        return 1;
    }
    return 0;
}
