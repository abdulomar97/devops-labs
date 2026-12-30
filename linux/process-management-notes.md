# Linux Process Management

## Overview

I learned how to monitor running processes, manage background jobs and terminate processes using the Linux command line.

## Viewing Processes

```bash
ps aux
ps aux | grep nginx
```

- `ps aux` - Displays running processes across all users.
- `grep nginx` - Filters the output for processes matching nginx.

## Real-Time Monitoring

```bash
top
sudo apt install htop
htop
```

- `top` - Displays running processes and system resource usage in real time.
- `htop` - Provides an interactive interface for monitoring and managing processes.

## Background and Foreground Processes

```bash
sleep 100 &
jobs
fg %1
```

- `&` - Runs a command in the background.
- `jobs` - Lists jobs managed by the current shell.
- `fg %1` - Brings job number 1 into the foreground.

Press `Ctrl + Z` to suspend the foreground process, then run:

```bash
bg %1
```

- `bg %1` - Resumes the suspended job in the background.

## Terminating Processes

```bash
kill <PID>
killall sleep
```

- `kill` - Sends a termination signal to a process using its process ID (PID).
- `killall` - Sends a termination signal to processes matching a specified name.

Using `kill` with a specific PID is safer when targeting an individual process.

## Practical Exercise

Start a long-running background process and identify its PID.

```bash
sleep 300 &
jobs -l
```

The `jobs -l` command displays jobs along with their process IDs.

Terminate the process using its PID:

```bash
kill <PID>
jobs
```

Replace `<PID>` with the actual process ID.

The `jobs` command can then be used to check whether the process has terminated.

## Relevance to DevOps

Process management is useful for monitoring server performance, identifying resource-intensive processes and troubleshooting unresponsive applications.
