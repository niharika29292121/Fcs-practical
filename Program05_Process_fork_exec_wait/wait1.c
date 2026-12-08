#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    setbuf(stdout, NULL);
    pid_t pid = fork();

    if (pid == 0) {
        printf("Child  (PID %d) running 'date'\n", getpid());
        execlp("date", "date", NULL);
        exit(1);
    } else {
        int status;
        printf("Parent (PID %d) waiting for child %d\n",
               getpid(), pid);
        wait(&status);
        if (WIFEXITED(status))
            printf("Child exited with status %d\n",
                   WEXITSTATUS(status));
    }
    return 0;
}
