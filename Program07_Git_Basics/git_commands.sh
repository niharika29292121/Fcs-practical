#!/bin/bash
# Program 7 - Version control and basic Git operations
git --version
git config --global user.name "Niharika"
git config --global user.email "niharika@example.com"

mkdir fcs-project
cd fcs-project
git init -b main

echo "# FCS Practical Project" > README.md
git status
git add README.md
git status
git commit -m "Add README file"

cp ../hello.c .
git add hello.c
git commit -m "Add hello.c program"

echo "Course: 26CSE0107" >> README.md
git diff
git add README.md
git commit -m "Update README"

git log --oneline
git log -n 2
