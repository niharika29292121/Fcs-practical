#!/bin/bash
# Program 2 - Basic Linux commands: navigation, file manipulation, viewing
# Setup: practical folder contains notes.txt, data.txt and folder Docs (with report.txt)
mkdir -p Docs && echo "report" > Docs/report.txt
echo "hello data" > data.txt

# 1. Navigation
ls
ls -l
ls -a
ls -lh
cd Docs
pwd
cd ..

# 2. File manipulation
cp notes.txt backup.txt
cp -r Docs Docs_copy
mv backup.txt Docs/
mv data.txt info.txt
ls
rm info.txt
rm -r Docs_copy
ls
ls Docs

# 3. Viewing files
cat notes.txt
cat -n notes.txt
head -n 3 notes.txt
tail -n 2 notes.txt
less notes.txt        # Space = next page, /word = search, q = quit

# 4. Locating commands
whereis ls
whatis cp
whatis mv
which gcc
