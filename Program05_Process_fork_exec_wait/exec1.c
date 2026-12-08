#include <stdio.h>
#include <unistd.h>

int main()
{
    setbuf(stdout, NULL);
    printf("Before exec: PID = %d\n", getpid());
    execl("/bin/ls", "ls", "-l", "exec1.c", NULL);
    perror("exec failed");   /* reached only if exec fails */
    return 1;
}
