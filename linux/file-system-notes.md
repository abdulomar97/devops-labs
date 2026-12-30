# Linux File System Navigation

## Overview

As part of my DevOps training with CoderCo, I practised navigating the Linux file system, managing files and directories, and viewing file contents using the command line.

## Navigation

```bash
cd /var/log
ls -lah
pwd
```

- `cd /var/log` - Navigates to the system logs directory.
- `ls -lah` - Lists files, including hidden files, with detailed information and human-readable sizes.
- `pwd` - Displays the current working directory.

## File Operations

```bash
touch test.txt
mkdir -p projects/demo
cp test.txt projects/demo/
mv projects/demo/test.txt projects/demo/backup.txt
rm projects/demo/backup.txt
```

- `touch` - Creates an empty file if it does not already exist.
- `mkdir -p` - Creates directories and any missing parent directories.
- `cp` - Copies files.
- `mv` - Moves or renames files.
- `rm` - Removes files.

These operations should be performed in a writable practice directory.

## Viewing Files

```bash
cat /etc/passwd
less /var/log/syslog
head -n 20 /etc/services
tail -f /var/log/auth.log
```

- `cat` - Displays the contents of a file.
- `less` - Allows navigation through large files without displaying everything at once.
- `head -n 20` - Displays the first 20 lines of a file.
- `tail -f` - Monitors new lines being added to a file in real time.

Log file locations and access permissions can vary between Linux distributions.

## Five Useful Commands

1. `ls -lah` - Useful for inspecting files, permissions and ownership.
2. `mkdir -p` - Creates nested directory structures efficiently.
3. `mv` - Moves and renames files.
4. `less` - Useful for reading large configuration and log files.
5. `tail -f` - Useful for monitoring logs and troubleshooting running applications.

## Relevance to DevOps

File system navigation and file management are essential for working with Linux servers, managing configuration files, monitoring logs and troubleshooting applications.
