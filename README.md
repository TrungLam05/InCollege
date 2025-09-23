# InCollege

A new application for students to find jobs and connect with each other.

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

## Sprint 3 New Functionality

1. Basic user Search Functionality

After a successful login, users will now be able to use the "Find someone you know" feature to search other users by their full name.

When selected, the system will prompt the user to enter the following fields:

Required fields:

First Name Last Name

If a user with the exact first and last name exists, their full profile will be displayed. If no such user exists, an appropriate message will be shown.

2. Enhanced Self-Profile Viewing

The "View My Profile" option that was implemented last week now reliably displays all information users have entered into their profile.

## Preparing your input for Sprint 3

The precise input format is in `src/InCollege-Input.txt` file, copy paste it into `src/InCollege-Test.txt` and after running output will appear in `src/InCollege-Output.txt`.

This is the InCollege-Input.txt file content below.

As you can see numbers are used to nagivate the initial menu items and after login menu items. Once a user has logged in they can choose the second option to search for other users by their full name. The fifth option is to view their own profile. Once a user has entered the first and last name of the user they are searching for, if a user with that exact name exists, their full profile will be displayed.

To view profile, press 5. To find someone you know, press 2.
```
Welcome to InCollege!
1. Log In
2. Create New Account
Enter your choice:
1
You selected Log In.
Please enter your username:
testAccount2
Please enter your password:
Password2!
You have successfully logged in. Welcome, testAccount2!
You are on the main page
Select one of five options
     1.Job search/internship
     2.Find someone you know
     3.Learn a new skill
     4.Create/Edit My Profile
     5.View My Profile
5
You selected View My Profile.
--- Your Profile ---
Name: Tona Preacher
University: USC
Graduation Year: 2027
Major: Communication
About Me: I like cats
Experience #1
  Job Title: Media Intern
  Company: NY Times
  Dates: 08/25-09/25
  Description: wrote cat stuff
Experience #2
  Job Title: Media Intern 2
  Company: Medium
  Dates: 05/24-09/24
  Description: wrote more cat stuff
Experience #3
  Job Title: News Intern
  Company: CNN
  Dates: 05/23-09/23
  Description: reported cat news
Degree #1
  Degree: Marketing
  University: UNT
  Years: 2016-2020
Degree #2
  Degree: Media Studies
  University: UTA
  Years: 2020-2022
Degree #3
  Degree: Communication
  University: USC
  Years: 2022-2027
You are on the main page
Select one of five options
     1.Job search/internship
     2.Find someone you know
     3.Learn a new skill
     4.Create/Edit My Profile
     5.View My Profile
2
You selected Find someone you know.
--- Find Someone You Know ---
Enter the full name of the person you are looking for:
Mayla Smith
--- Profile Found ---
Name: Mayla Smith
University: MIT
Graduation Year: 2025
Major: Computer Science
About Me: N/A
Experience #1: N/A
Experience #2: N/A
Experience #3: N/A
Degree #1: N/A
Degree #2: N/A
Degree #3: N/A
You are on the main page
Select one of five options
     1.Job search/internship
     2.Find someone you know
     3.Learn a new skill
     4.Create/Edit My Profile
     5.View My Profile
2
You selected Find someone you know.
--- Find Someone You Know ---
Enter the full name of the person you are looking for:
John Smith
No one by that name could be found.
You are on the main page
Select one of five options
     1.Job search/internship
     2.Find someone you know
     3.Learn a new skill
     4.Create/Edit My Profile
     5.View My Profile
Thank you for using InCollege. Goodbye!
```



