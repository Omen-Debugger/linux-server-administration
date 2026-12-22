# Linux Server Administration

A hands-on Linux administration project focused on learning and automating essential server management tasks using Bash scripting and Linux command-line tools.

## Project Overview

This project demonstrates practical Linux system administration skills through shell scripts that collect system information and monitor important server resources.

The goal is to understand Linux fundamentals, automate routine administrative tasks, and build a foundation for DevOps engineering.

## Technologies Used

- Ubuntu Linux 26.04 LTS
- Bash Shell Scripting
- Linux Command Line
- Git and GitHub

## Project Structure

```text
linux-server-administration/
├── README.md
├── scripts/
│   ├── system-info.sh
│   ├── disk-usage.sh
│   └── memory-usage.sh
├── docs/
└── screenshots/
```

## Scripts

| Script | Purpose |
|---|---|
| `system-info.sh` | Displays hostname, OS, kernel, CPU and architecture information. |
| `disk-usage.sh` | Monitors disk usage and warns when usage reaches 80%. |
| `memory-usage.sh` | Monitors RAM and swap usage with an 80% warning threshold. |
| `server-health.sh` | Combines disk, memory and uptime checks into one health report. |

## How to Run

Clone the repository:

```bash
git clone <your-github-repository-url>
cd linux-server-administration
```

Make scripts executable:

```bash
chmod +x scripts/*.sh
```

Run the system information script:

```bash
./scripts/system-info.sh
```

## Learning Objectives

- Understand Linux filesystem and directory structure.
- Work with Linux commands and system utilities.
- Learn Bash scripting and command substitution.
- Monitor disk and memory usage.
- Automate basic Linux administration tasks.
- Understand Git version control and GitHub workflows.

## Project Status

**In Progress** – More administration scripts and documentation will be added as the project develops.

## Author

Vedant

**Focus:** Linux | Bash Scripting | DevOps Engineering
