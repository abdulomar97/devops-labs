#!/bin/bash

# Ask for the source directory
read -r -p "Enter source directory: " source

# Check if the directory exists
if [ ! -d "$source" ]; then
    echo "Error: Source directory does not exist."
    exit 1
fi

# Create a timestamped backup directory
timestamp=$(date +%Y-%m-%d_%H-%M-%S)
backup="backup_$timestamp"

mkdir -p "$backup" || exit 1
echo "Backup directory created: $backup"

# Copy text files and count successful backups
count=0

for file in "$source"/*.txt; do
    if [ -f "$file" ]; then
        if cp -- "$file" "$backup/"; then
            count=$((count + 1))
        else
            echo "Error copying $file"
            exit 1
        fi
    fi
done

echo "Backup complete!"
echo "Files backed up: $count"
