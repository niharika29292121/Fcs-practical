#!/bin/bash
# Program 8 - Command-line operations: file management, navigation, viewing, help

# 1. Creating, writing and viewing files
mkdir Lab
cd Lab
touch a.txt b.txt
echo "Linux is free" > a.txt                        # > overwrites
echo "Ubuntu is a Linux distribution" >> a.txt      # >> appends
cat a.txt
wc a.txt                                            # lines words bytes
ls -l

# 2. File management and searching
cp a.txt c.txt
mv b.txt notes.txt
rm c.txt
ls
find . -name "*.txt"
grep -n "Linux" a.txt
grep -c "Ubuntu" a.txt

# 3. Directory navigation
pwd
mkdir -p Sub/Deep
cd Sub/Deep
pwd
cd ../..
pwd
ls -R

# 4. Help
ls --help | head -n 6
man cp | head -n 8
type cd
