#!/bin/bash
# Program 4 - Basic and user status commands

# 1. User and system information
whoami
id
hostname
uname
uname -a
tty
who

# 2. Date, calendar, uptime and memory
date
date +"%d-%m-%Y %H:%M:%S"
cal
uptime
free -h

# 3. Help, history, sudo and su
help cd | head -n 4
man ls | head -n 8
history | tail -n 5
sudo whoami
su - otheruser        # switch user (needs another user account)

# 4. Screen / system
clear                 # shortcut Ctrl+L
# sudo reboot         # restarts the machine (output not shown)
