#!/bin/bash

# Ask the user for a filename
read -r -p "Enter filename to check: " filename

# Check if the file exists
if [ -f "$filename" ]; then
    echo "File '$filename' exists."

    # Check read permission
    if [ -r "$filename" ]; then
        echo "File is readable."
    else
        echo "File is not readable."
    fi

    # Check write permission
    if [ -w "$filename" ]; then
        echo "File is writable."
    else
        echo "File is not writable."
    fi

    # Check execute permission
    if [ -x "$filename" ]; then
        echo "File is executable."
    else
        echo "File is not executable."
    fi
else
    echo "File does not exist or is not a regular file."
    exit 1
fi
