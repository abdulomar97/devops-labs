# Linux Permissions and Ownership

## Overview

During my Linux module with CoderCo, I learned how to manage file permissions, change ownership and control access to files and scripts.

## Creating and Executing a Script

```bash
printf '#!/bin/bash\necho "Hello DevOps"\n' > hello.sh
chmod +x hello.sh
./hello.sh
```

- `printf` - Creates a Bash script containing a simple message.
- `chmod +x` - Adds executable permissions to the script.
- `./hello.sh` - Executes the script.

Expected output:

```text
Hello DevOps
```

## Changing Ownership

```bash
sudo chown root:root hello.sh
ls -l hello.sh
```

- `sudo` - Executes a command with elevated privileges.
- `chown root:root` - Changes the file owner and group to root.
- `ls -l` - Displays detailed file information, including permissions and ownership.

## Understanding Permissions

Example permissions:

```text
-rwxr-xr-x
```

- Owner: `rwx` - Read, write and execute.
- Group: `r-x` - Read and execute.
- Others: `r-x` - Read and execute.

Numeric permission values:

- Read (r) = 4
- Write (w) = 2
- Execute (x) = 1

## Permissions Challenge

Create a file where the owner can read and write, but the group and others can only read.

```bash
touch example.txt
chmod 644 example.txt
ls -l example.txt
```

Expected permissions:

```text
-rw-r--r--
```

- Owner (6): Read and write.
- Group (4): Read only.
- Others (4): Read only.

## Relevance to DevOps

Understanding permissions and ownership is important for securing Linux servers, protecting configuration files and controlling access to scripts and applications.
