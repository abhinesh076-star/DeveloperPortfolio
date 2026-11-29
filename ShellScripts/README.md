
# Q2 - Bash Automation Scripts

## Objective
To demonstrate Linux shell scripting and automate
common system administration tasks using Bash.

## Scripts Developed

### 1. system_info.sh
Automatically collects and displays system information.

Features:
- Current username
- Hostname
- Operating system
- Kernel version
- CPU information
- Memory information
- Disk usage

### 2. disk_monitor.sh
Monitors available disk space and checks disk usage.

Features:
- Calculates root filesystem usage
- Uses conditional statements
- Displays a warning when usage reaches 80%
- Displays a healthy status when usage is below 80%

### 3. backup.sh
Creates timestamped compressed backups of the project.

Features:
- Creates a backup directory automatically
- Uses tar to compress project files
- Generates timestamped backup filenames
- Checks whether backup creation succeeds
- Stores backups outside the project directory

## Concepts and Commands Used

| Command / Concept | Purpose |
|---|---|
| #!/bin/bash | Specifies Bash interpreter |
| echo | Displays messages |
| whoami | Identifies current user |
| uname | Displays kernel information |
| lscpu | Displays CPU information |
| free -h | Displays memory information |
| df -h | Displays disk information |
| awk | Extracts specific output |
| grep | Searches matching text |
| if / else | Performs conditional checks |
| chmod +x | Makes scripts executable |
| tar -czf | Creates compressed archives |
| mkdir -p | Creates directories |

## Execution Instructions

Make scripts executable:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./system_info.sh
./disk_monitor.sh
./backup.sh
```

## Learning Outcomes

- Learned Bash scripting fundamentals.
- Automated Linux system information collection.
- Implemented conditional statements.
- Created automated compressed backups.
- Practiced file permissions and command-line tools.
