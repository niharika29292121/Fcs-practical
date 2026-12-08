#!/bin/bash
# Program 9 - Creating and managing a GitHub repository
# Step 1 (browser): github.com -> New repository -> name: fcs-practical -> Public -> Create repository
#                   Copy the HTTPS URL. GitHub asks for a Personal Access Token instead of a password.

# Step 2: connect the local repository
git init -b main
echo "# FCS Practical" > README.md
git add README.md
git commit -m "First commit"
git remote add origin https://github.com/niharika-fcs/fcs-practical.git
git remote -v

# Step 3: synchronise
git push -u origin main      # upload local commits
git pull                     # download and merge remote changes
cd ..
git clone https://github.com/niharika-fcs/fcs-practical.git
