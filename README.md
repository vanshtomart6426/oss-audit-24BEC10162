# OSS Audit — Git
### `oss-audit-24BEC10162`

**Student:** Vansh Tomar
**Registration Number:** 24BEC10162
**Course:** Open Source Software
**Chosen Software:** Git (Version Control System) — Licensed under GNU GPL v2

---

## What This Repository Contains

This repository is the complete submission for the Open Source Audit project. It includes five shell scripts that demonstrate practical Linux and open-source skills, each tied to the philosophical and technical themes explored in the written report.

| File | Description |
|------|-------------|
| `script1_system_identity.sh` | Displays a system welcome screen with kernel, user, uptime, and license info |
| `script2_package_inspector.sh` | Checks if a FOSS package is installed and prints a philosophy note |
| `script3_disk_auditor.sh` | Audits key system directories for permissions, ownership, and disk usage |
| `script4_log_analyzer.sh` | Reads a log file, counts keyword matches, and prints the last 5 matching lines |
| `script5_manifesto_generator.sh` | Interactively generates a personalised open-source philosophy statement |

---

## About the Chosen Software — Git

Git is a distributed version control system created by Linus Torvalds in April 2005. It was built as a direct response to the revocation of the free licence for BitKeeper, which the Linux kernel team had been using. Torvalds needed something fast, distributed, and free — so he built it himself in about ten days. Git is released under the **GNU General Public License v2 (GPL v2)**, which guarantees the four freedoms: to run, study, share, and modify the software.

Today, Git underpins virtually all modern software development. It is the engine behind GitHub, GitLab, and Bitbucket, and it is used by millions of developers worldwide.

---

## How to Run Each Script on Linux

### Prerequisites

Make sure you are on a Linux system (Ubuntu, Fedora, Debian, CentOS, or a VM). All scripts require Bash (version 4+), which is installed by default on all major Linux distributions.

**Clone this repository:**
```bash
git clone https://github.com/<your-username>/oss-audit-24BEC10128.git
cd oss-audit-24BEC10128
```

**Make all scripts executable:**
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

---

### Script 1 — System Identity Report

**What it does:** Prints a formatted welcome screen showing the Linux distro, kernel version, logged-in user, home directory, system uptime, current date/time, and the open-source licence that covers the OS and Git.

**Shell concepts used:** Variables, `echo`, command substitution `$()`, `uname`, `whoami`, `uptime`, `date`, `cat /etc/os-release`

**Run it:**
```bash
./script1_system_identity.sh
```

**Expected output:**
```
================================================================
         OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT
================================================================
 Student  : Vipul Malviya
 Reg No   : 24BEC10128
 Software : Git
----------------------------------------------------------------
 SYSTEM INFORMATION
----------------------------------------------------------------
 Distribution : Ubuntu 22.04.3 LTS
 Kernel       : 5.15.0-91-generic
 User         : vipul
 Home Dir     : /home/vipul
 Uptime       : up 2 hours, 34 minutes
 ...
```

---

### Script 2 — FOSS Package Inspector

**What it does:** Checks whether a specified package is installed on the system (supports both RPM and Debian-based systems), displays its version and licence, then uses a `case` statement to print a one-line philosophy note about that package.

**Shell concepts used:** `if-then-else`, `case` statement, `rpm -qi`, `dpkg -l`, pipe with `grep`, command-line arguments `$1`

**Run it:**
```bash
# Default: inspects 'git'
./script2_package_inspector.sh

# Or specify a different package
./script2_package_inspector.sh firefox
./script2_package_inspector.sh python3
./script2_package_inspector.sh vlc
```

---

### Script 3 — Disk and Permission Auditor

**What it does:** Loops through a predefined list of important system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, etc.) and reports the permissions, owner, group, and disk usage of each. Also includes a dedicated Git-specific audit section that checks for Git's config files and directories.

**Shell concepts used:** `for` loop, arrays, `ls -ld`, `du -sh`, `awk`, `cut`, conditional `-d` test

**Run it:**
```bash
./script3_disk_auditor.sh
```

> Note: Some directories like `/var/log` may require `sudo` to calculate full disk usage.

```bash
sudo ./script3_disk_auditor.sh
```

---

### Script 4 — Log File Analyzer

**What it does:** Reads a log file line by line, counts how many lines contain a specified keyword (default: `error`), and prints the last 5 matching lines. Includes a retry loop if the file is empty, and validates that the file exists before processing.

**Shell concepts used:** `while IFS= read -r` loop, `if-then`, counter variables, command-line arguments `$1` and `$2`, `grep -i`, `tail`, exit codes

**Run it:**
```bash
# Analyze /var/log/syslog for 'error' (default keyword)
./script4_log_analyzer.sh /var/log/syslog

# Specify a custom keyword
./script4_log_analyzer.sh /var/log/syslog warning

# On systems using journald, first export a log:
journalctl > /tmp/system.log
./script4_log_analyzer.sh /tmp/system.log error
```

---

### Script 5 — Open Source Manifesto Generator

**What it does:** Interactively asks the user three questions, then composes a personalised open-source philosophy paragraph using their answers. Saves the manifesto to a `.txt` file named after the current user and displays it on screen.

**Shell concepts used:** `read` for interactive input, string concatenation, writing to file with `>` and `>>`, `date` command, alias concept demonstrated via comment

**Run it:**
```bash
./script5_manifesto_generator.sh
```

You will be prompted:
```
 1. Name one open-source tool you use every day:
 2. In one word, what does 'freedom' mean to you?
 3. Name one thing you would build and share freely:
```

The output file will be saved as `manifesto_<username>.txt` in the current directory.

---

## Dependencies

| Dependency | Purpose | Install Command |
|------------|---------|-----------------|
| `bash` (v4+) | Run all scripts | Pre-installed on all Linux systems |
| `git` | Script 2 default package | `sudo apt install git` / `sudo dnf install git` |
| `coreutils` | `du`, `df`, `date`, `whoami`, `uname` | Pre-installed |
| `grep` | Keyword matching in scripts 2 & 4 | Pre-installed |
| `awk` | Field extraction in scripts 1 & 3 | Pre-installed |

No third-party libraries or internet access are required.

---

## Project Report

The full written report (12–16 pages) is submitted separately as a PDF on the VITyarthi portal. It covers:

- **Part A** — Origin story of Git, GPL v2 licence analysis, and ethical reflection on open source
- **Part B** — Git's Linux footprint: directories, users, service management
- **Part C** — The FOSS ecosystem around Git
- **Part D** — Git vs proprietary alternatives (comparison table and verdict)

---

## Academic Integrity

All shell scripts were written and tested by Vipul Malviya. All report content is original writing based on research from official sources including the Git documentation, GNU Philosophy pages, and Eric S. Raymond's *The Cathedral and the Bazaar*. No AI-generated text has been submitted as original work in the report.

---

*"In real open source, you have the right to control your own destiny."* — Linus Torvalds
