# DevSetup – One Click, Ready to Code

DevSetup is a Windows-based developer environment setup helper designed primarily for students. It uses Windows Batch scripts and Windows Package Manager (WinGet) to check for and install common programming tools.

The goal is to reduce the time spent setting up a new Windows laptop for programming classes, assignments, and student projects.

## Current features

- Main menu with **Install Everything**, **Custom Installation**, and individual setup checks.
- Detects or installs Python, Java JDK, Git, Node.js, PHP, and Visual Studio Code through WinGet.
- C/C++ compiler setup through the MSYS2 UCRT64 environment.
- Installs common academic Python packages from `config/requirements-academic.txt`.
- Detects a MySQL Server executable, checks the configured WAMP MySQL service, and checks whether MySQL Workbench is registered with WinGet.
- Writes installation activity to `logs/installation.log`.

> **Important:** MySQL support currently performs detection only. It does not install or configure MySQL Server. Existing installations such as WAMP are detected to help avoid duplicate database servers and port conflicts.

## Requirements

- Windows 10 or Windows 11 (64-bit recommended).
- Internet connection for downloading tools and Python packages.
- WinGet / App Installer for WinGet-based installations.
- Permission to install software. Some installers may request administrator approval.
- Python available on PATH before running the academic package installer.

## Project structure

```text
DevSetup/
│
├── setup.bat
│
├── scripts/
│   ├── system_check.bat
│   ├── install_academic.bat
│   ├── install_cpp.bat
│   └── check_mysql.bat
│
├── config/
│   └── requirements-academic.txt
│
└── logs/
    └── installation.log
```

The `logs` folder and installation log are created automatically when the main installer runs. Keep the script filenames and folder names consistent with the calls made from `setup.bat`.

## Getting started

1. Download or clone the project.
2. Keep the folder structure shown above.
3. Open Command Prompt or PowerShell in the project folder.
4. Run the main installer:

   ```bat
   setup.bat
   ```

5. Choose an option from the menu.

For example, to run the MySQL detection script directly:

```bat
scripts\check_mysql.bat
```

## Main menu

The main menu currently provides:

| Option | Action |
|---|---|
| Install Everything | Runs the configured tool installers and checks |
| Custom Installation | Lets the user choose selected tools |
| Check System | Runs the system-check script |
| Install Academic Packages | Installs packages from the academic requirements file |
| Install C/C++ Compiler | Runs the MSYS2/GCC setup script |
| Check MySQL Environment | Detects MySQL Server, checks the WAMP service, and checks Workbench |
| Exit | Closes DevSetup |

The exact menu options are defined in `setup.bat`.

## Python academic packages

The package list is maintained in:

```text
config/requirements-academic.txt
```

Install them manually from the project root with:

```bat
python -m pip install -r config\requirements-academic.txt
```

This installs packages into the Python environment selected by the `python` command. For cleaner project isolation, a future version should create and use a dedicated virtual environment rather than installing packages into the system Python.

## C/C++ compiler

The C/C++ setup script uses MSYS2 and the UCRT64 toolchain. The expected compiler directory is commonly:

```text
C:\msys64\ucrt64\bin
```

After installation and PATH configuration, open a **new** terminal and verify:

```bat
gcc --version
g++ --version
gdb --version
```

The actual MSYS2 installation path may differ if the user selected a different location.

## MySQL detection

The MySQL check script currently:

- Searches PATH for `mysqld.exe`.
- Checks the common WAMP MySQL installation folders.
- Checks the `wampmysqld64` Windows service.
- Uses WinGet to check for the MySQL Workbench package.

The current service check is WAMP-specific. Other MySQL installations may use a different Windows service name and will need broader service discovery in a future update.

DevSetup does not read, store, or reset database passwords.

## Logs

Installation activity is written to:

```text
logs/installation.log
```

If an installation fails, review this file and the installer output before retrying.

## Safety and usage notes

- Review installation prompts before approving them.
- Do not run scripts from an untrusted source.
- Do not delete existing database folders or services to resolve an installation issue.
- Avoid installing a second database server until checking whether one is already installed and using the default port.
- Some tools may require a terminal restart before newly added PATH entries are available.
- Existing software may be detected and skipped; a skipped tool is not necessarily installed by DevSetup.

## Known limitations

- This project currently targets Windows and uses `.bat` scripts.
- WinGet package availability and package identifiers can change.
- The installer verifies tools using command availability; this does not always prove that a specific requested version is installed.
- The C/C++ and MySQL scripts may need adjustment for non-default installation paths.
- MySQL support is currently detection-only.
- Academic packages are installed into the active Python environment unless a virtual environment is added.

## Future improvements

- Detect Windows version, architecture, RAM, free disk space, and internet connectivity before installation.
- Use virtual environments for academic Python packages.
- Detect more MySQL service names and installation paths.
- Add PostgreSQL, SQLite, and MongoDB checks.
- Add a clearer installation summary with per-tool status and versions.
- Improve error handling and logging in child scripts.
- Add student profiles such as Web Development, Python Development, Java Development, and Data Science.

## Project purpose

DevSetup is a student-focused project intended to make setting up a programming environment easier, more consistent, and less time-consuming.
