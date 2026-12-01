# Unix-Based System Administration Toolkit

An interactive, console-based, menu-driven **System Administration Toolkit** built using **Bash Scripting** and **Unix Commands**. Developed as an Operating System course project to simplify routine administrative tasks through a unified terminal interface.

---

## Features & Modules

1. **File Management** (`modules/file_management.sh`)
   - List files and directories with detailed metadata (`ls -lah`)
   - Create new directories and empty files (`mkdir -p`, `touch`)
   - Copy, rename/move, safely delete with confirmation, and search files (`cp`, `mv`, `rm -i`, `find`)

2. **Process Management** (`modules/process_management.sh`)
   - View active shell processes (`ps`) and host Windows processes (`ps -W`)
   - Safely terminate processes using Process ID (`kill -TERM <PID>`) with input validation

3. **Disk Usage** (`modules/disk_usage.sh`)
   - Check overall filesystem disk space in human-readable format (`df -h`)
   - Inspect current directory size or any user-specified folder size (`du -sh`)

4. **User Information** (`modules/user_information.sh`)
   - Display current username, UID/GID details, logged-in sessions, and user groups (`whoami`, `id`, `who`, `groups`)

5. **File Permission** (`modules/file_permission.sh`)
   - View file/directory permissions (`ls -l`) and detailed metadata (`stat`)
   - Modify access permissions using octal notation such as `644`, `755`, or `700` (`chmod`)

6. **System Information** (`modules/system_information.sh`)
   - View OS & kernel details, system hostname, architecture, date/time, system uptime, and current working directory (`uname -a`, `hostname`, `date`, `uptime`, `pwd`)

7. **Backup & Restore** (`modules/backup_restore.sh`)
   - Create timestamped `.tar.gz` compressed backups of files or folders (`tar -czf`)
   - List available backups, restore archives into target directories (`tar -xzf`), and maintain timestamped activity logs (`logs/backup.log`)

---

## Project Structure

```text
Unix-System-Toolkit/
├── main.sh                         # Main controller script & menu interface
├── modules/
│   ├── file_management.sh          # File & directory operations
│   ├── process_management.sh       # Process monitoring & termination
│   ├── disk_usage.sh               # Disk space & folder size checks
│   ├── user_information.sh         # User & group information
│   ├── file_permission.sh          # File permission & metadata viewer/editor
│   ├── system_information.sh       # OS, kernel & hardware information
│   └── backup_restore.sh           # Automated backup, restore & logging
├── backup/                         # Stores generated .tar.gz backup archives
├── logs/                           # Stores backup/restore history logs
└── README.md                       # Project documentation
```

---

## Prerequisites

* **Windows Users:** [Git for Windows (Git Bash)](https://git-scm.com/downloads) or WSL (Ubuntu)
* **Linux / macOS Users:** Built-in Terminal with `bash` shell (no extra installation required)

---

## How to Run

1. **Download or Extract the Project:**
   Place or extract the `Unix-System-Toolkit` folder anywhere on your computer (e.g., `Desktop`, `Downloads`, or `Home` directory).

2. **Open a Bash Terminal inside the Project Folder:**
   * **Windows (Easiest Way):** Open the `Unix-System-Toolkit` folder in File Explorer, **Right-Click** on an empty space inside the folder, and select **"Open Git Bash here"** (or open the folder in VS Code and select **Git Bash** in the Terminal).
   * **Linux / macOS / Terminal:** Open your terminal and navigate to wherever you saved the folder using `cd`:
     ```bash
     cd path/to/Unix-System-Toolkit
     ```

3. **Run the Application:**
   Execute the main script directly using `bash`:
   ```bash
   bash main.sh
   ```
   *(Optional)* Alternatively, grant execute permissions to all scripts and run directly:
   ```bash
   chmod +x main.sh modules/*.sh
   ./main.sh
   ```

---

## Notes & Compatibility

* **Cross-Platform Behavior:** All modules work out-of-the-box on both **Git Bash (Windows)** and native **Linux/Ubuntu** environments.
* **Windows-Specific Notes:** In Git Bash, `ps -W` displays Windows host processes, whereas commands like `who` or `uptime` may show limited output compared to a native Linux distribution.
* **Safe Testing:** When testing the **Terminate Process** feature, only terminate safe background test processes (such as `sleep 300 &`) rather than critical system processes.