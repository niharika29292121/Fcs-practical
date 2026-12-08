#!/bin/bash
# Program 6 - memory commands and system calls
free -h
vmstat 1 5
head -n 5 /proc/meminfo

gcc memalloc.c -o memalloc
./memalloc
