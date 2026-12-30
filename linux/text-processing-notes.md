# Linux Text Processing

## Overview

I learned how to search, filter, extract and manipulate text using Linux command-line tools. These commands are particularly useful when working with log files and system information.

## Searching with grep

```bash
grep "error" /var/log/syslog
grep -r "TODO" ~/projects/
```

- `grep` - Searches for lines matching a specified pattern.
- `grep -r` - Searches recursively through files and directories.

## Case-Insensitive Searching

```bash
grep -i "failed" /var/log/auth.log | wc -l
```

- `grep -i` - Searches without distinguishing between uppercase and lowercase letters.
- `wc -l` - Counts the number of lines.

This command counts log entries containing the word "failed".

## Extracting Information with awk

```bash
ps aux | awk '{print $1, $11}'
cat /etc/passwd | awk -F: '{print $1, $6}'
```

- `awk` - Processes text and extracts specific fields.
- `$1` and `$11` - Extract the user and command fields from the process listing.
- `-F:` - Uses a colon as the field separator.
- `$1` and `$6` - Extract usernames and home directories from `/etc/passwd`.

## Manipulating Text with sed

```bash
sed 's/old/new/g' file.txt
sed -n '10,20p' file.txt
```

- `s/old/new/g` - Replaces all occurrences of "old" with "new" on each line.
- `-n '10,20p'` - Displays only lines 10 to 20.

By default, sed displays the modified text without changing the original file.

## Combining Commands with Pipes

```bash
cat /var/log/syslog | grep "error" | awk '{print $1, $2, $3}' | sort | uniq
```

- `cat` - Reads the log file.
- `grep` - Filters lines containing "error".
- `awk` - Extracts the first three fields.
- `sort` - Sorts the extracted lines.
- `uniq` - Removes adjacent duplicate lines.
- `|` - Passes the output of one command into the next command.

## Text Processing Challenge

List all users with `/bin/bash` as their shell.

```bash
awk -F: '$7 == "/bin/bash" {print $1}' /etc/passwd
```

- `-F:` - Separates fields using a colon.
- `$7 == "/bin/bash"` - Checks whether the user's shell is Bash.
- `{print $1}` - Displays the username.

## Relevance to DevOps

Text processing is useful for analysing logs, troubleshooting applications, extracting system information and automating administrative tasks.
