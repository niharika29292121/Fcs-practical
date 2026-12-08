#!/bin/bash
# Program 3 - Directory-oriented commands: cd, pwd, mkdir, rmdir

# 1. pwd, mkdir and cd
pwd
mkdir Project
mkdir -v Notes Images
mkdir -p College/Sem1/FCS
ls
cd College/Sem1/FCS
pwd
cd ..
pwd
cd            # go to home directory
pwd
cd -          # go back to previous directory

# 2. rmdir and its options
rmdir Notes
rmdir -v Images
rmdir College                 # fails: directory not empty
rmdir -p College/Sem1/FCS     # removes FCS, Sem1 and College
ls
