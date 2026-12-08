#!/bin/bash
# Program 1 - commands used (run line by line on Ubuntu)
# 1. Linux setup / customisation
sudo apt update
sudo apt upgrade -y
sudo hostnamectl set-hostname niharika-vm
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
lsb_release -a
uname -r
hostname
whoami

# 2. GCC installation check
sudo apt install build-essential
gcc --version

# 3. Compilation stages
gcc -E hello.c -o hello.i      # preprocessing
gcc -S hello.c                 # assembly
gcc -c hello.c                 # object file
gcc -Wall hello.c -o hello     # full compile + link
ls -l
./hello

# 4. Time stamping
stat hello.c
touch -a -t 202601011200.00 hello.c   # change access time
touch -m -t 202612051030.15 hello.c   # change modify time
stat hello.c

# 5. Makefile
make clean
make
make run
make
make clean
