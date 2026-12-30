#!/bin/bash

# Create a directory
mkdir -p bash_demo
echo "Directory 'bash_demo' created."

# Navigate into the directory
cd bash_demo || exit 1

# Create a text file
touch demo.txt
echo "File 'demo.txt' created."

# Write text with the current date
echo "This file was created by a Bash script on $(date +%F)" > demo.txt

# Display the file contents
echo "File contents:"
cat demo.txt
