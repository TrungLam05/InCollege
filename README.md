# GNU COBOL + Docker + VS Code (Dev Containers)

A cross-platform template for teaching **GNU COBOL** using **Docker** and **VS Code Dev Containers**.
Works the same on **Windows 11** and **macOS** (Apple Silicon and Intel).

## Quick Start (Students)

**Prerequisites**
- Install **Docker Desktop**: https://www.docker.com/products/docker-desktop/
  - Windows: enable **WSL 2** backend during installation.
- Install **VS Code**: https://code.visualstudio.com/
- In VS Code, install the **Dev Containers** extension (ID: `ms-vscode-remote.remote-containers`).

**Run the code**
1. Clone this repo and open it in VS Code.
2. Make sure Docker Desktop is open
2. When prompted, click **“Reopen in Container”**. (Or run *Dev Containers: Reopen in Container* from the Command Palette.)
3. Put your inputs in `src/InCollege-Test.txt`, that is the input file for the program. Sample input and sample output can be found in `src/InCollege-Input.txt` and `src/InCollege-SampleOutput.txt` respectively. If you want examples of different test cases, copy them to `src/InCollege-Test.txt` from any of the files in `src/Test Cases` folder.
4. Open `src/InCollege.cob`.
5. Press **Ctrl+Shift+B** (or **⇧⌘B** on Mac) to **Build**, or run the task **COBOL: Run active file (after build)** from the command palette.
6. The compiled program will be placed in `bin/` and run in the VS Code terminal. Outputs generated can be found in `src/InCollege-Output.txt`. Accounts are stored in `src/InCollege-Accounts.txt` and profile are stored in `src/InCollege-Profiles.txt`. If you are trying to imitate a program that did not have any accounts yet, please delete the contents inside of the `src/InCollege-Accounts.txt` and `src/InCollege-Profiles.txt`. Some of the test cases for the Sprint 1 are built to depend on each other.

## Common Commands (inside the container)
```bash
# Compile and run a COBOL program manually
cobc -x -free -o bin/InCollege src/InCollege.cob
./bin/InCollege InCollege-Test.txt
```

## After Running ##
1. Output file can be found in 'src/InCollege-Output.txt'
2. If account is created, new account can be seen in 'src/InCollege-Accounts.txt'
3. If profile is created, it is in 'src/InCollege-Profiles.txt'

## Features
- Docker image with **Ubuntu 22.04 + GNU COBOL (gnucobol)**.
- VS Code tasks to **build and run the active COBOL file**.c
- Default UTF-8 locale configured.
- No extra installs on host OS beyond Docker + VS Code.

## Troubleshooting
- If VS Code doesn’t prompt to reopen in a container, run **Dev Containers: Reopen in Container** manually.
- On Windows, make sure Docker Desktop is running with **WSL 2** enabled.
- On Apple Silicon (M1/M2/M3), Docker will pull the correct multi-arch Ubuntu image automatically.
- If you see permission issues on `bin/` after pulling from a different OS, run: `sudo chmod -R a+rw bin` (inside the container).
- Make sure the InCollege-Accounts.txt file is empty when beginning testing. Make sure to update it throughout to allow for more account creations if needed

## Folder Structure
```
.devcontainer/         # Dev container config (Dockerfile, devcontainer.json)
.vscode/               # VS Code tasks
src/                   # Your COBOL source files
bin/                   # Build outputs (gitignored)
src/Expected Outputs   # We manually put there correct outputs of the tests
src/Test Cases         # Stores test cases
```

## Sprint 2 New Functionality

1. Profile Information Capture

After a successful login, users will now see an option: Create/Edit My Profile.

When selected, the system will prompt the user to enter the following fields:

Required fields:

First Name

Last Name

University/College Attended

Major

Graduation Year (must be a valid 4-digit year, e.g., 2025)

Optional fields:

About Me (short description)

Experience (up to 3 entries, each including: Title, Company/Organization, Dates, and optional Description)

Education (up to 3 entries, each including: Degree, University/College, Years Attended)

If a required field is missing or the graduation year is invalid, the system will prompt the user to re-enter the field.

2. Profile Viewing
After login, users can choose View My Profile from the main menu.

This displays the complete profile information entered or updated by the user.

## Preparing your input for Sprint 2
The precise input format is in `src/InCollege-Input.txt` file, copy paste it into `src/InCollege-Test.txt` and after running output will appear in `src/InCollege-Output.txt`.

This is the InCollege-Input.txt file content below.

As you can see numbers are used to nagivate the initial menu items and after login menu items. Profile data is filled in on the next line for each field. When the user is first prompted about the experiences, user can hit enter or type in anything they want, and they will be prompted about parts of the particular experience. If instead, user writes "DONE", they will skip adding experiences. User can choose to add 0, 1, 2, or 3 experiences entries. The same logic applies to "Education" section.

To view profile, press 5. Add years follow precise format. For example duration of experience is in "MM/YY-MM/YY" format. Education years attended are in "XXXX-XXXX" format.
```
1
LALALALA
Five!0000
4
Jane
Doe
UF
2026
Marketing
new bio

Software Intern
Google
05/25-09/25
Lalalalalalalalala

Software Intern 2
META
05/25-09/26
ahahahahahahahahhaah

Software Intern 3
Amazon
05/25-09/27
stuff and things

Computer Science
USF
2025-2029

Business
UCF
2024-2028

Marketing
FIU
2023-2027
```

