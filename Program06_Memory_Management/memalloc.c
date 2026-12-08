#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    void *start = sbrk(0);
    printf("Initial program break : %p\n", start);

    int *arr = (int *)malloc(1000 * sizeof(int));
    if (arr == NULL) {
        perror("malloc");
        return 1;
    }
    printf("malloc(4000) returned : %p\n", (void *)arr);
    printf("Program break now     : %p\n", sbrk(0));

    void *old = sbrk(4096);
    printf("sbrk(4096) old break  : %p\n", old);
    printf("New program break     : %p\n", sbrk(0));

    brk(old);               /* gives the 4096 bytes back */
    printf("After brk(old)        : %p\n", sbrk(0));

    free(arr);
    return 0;
}
