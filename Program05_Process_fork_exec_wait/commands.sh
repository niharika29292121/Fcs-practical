#!/bin/bash
# Program 5 - compile and run
gcc fork1.c -o fork1  && ./fork1
gcc exec1.c -o exec1  && ./exec1
gcc wait1.c -o wait1  && ./wait1
gcc zombie.c -o zombie
./zombie &
ps -o pid,ppid,stat,cmd      # child shows state Z [zombie] <defunct>
