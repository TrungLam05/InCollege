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
5. In your terminal, run the following commands to build and run the program:
```bash
make
make run

#Or, you can directly run without makefile:
cobc -c -free -o bin/SendRequest.o src/SendRequest.cob
cobc -c -free -o bin/ViewRequests.o src/ViewRequests.cob
cobc -c -free -o bin/ViewNetwork.o src/ViewNetwork.cob
cobc -c -free -o bin/Jobs.o src/Jobs.cob
cobc -x -free -o bin/InCollege src/InCollege.cob bin/SendRequest.o bin/ViewRequests.o bin/ViewNetwork.o bin/Jobs.o
./bin/InCollege
```
6. The compiled program will be placed in `bin/` and run in the VS Code terminal. Outputs generated can be found in `src/InCollege-Output.txt`. Accounts are stored in `src/InCollege-Accounts.txt` and profile are stored in `src/InCollege-Profiles.txt`. If you are trying to imitate a program that did not have any accounts yet, please delete the contents inside of the `src/InCollege-Accounts.txt` and `src/InCollege-Profiles.txt`. Pending and accepted connection requests are stored in `src/InCollege-Connections.txt`. Create jobs are stored in `src/InCollege-Jobs.txt` and are associated with users that added them.

## After Running ##
1. Output file can be found in 'src/InCollege-Output.txt'
2. If account is created, new account can be seen in 'src/InCollege-Accounts.txt'
3. If profile is created, it is in 'src/InCollege-Profiles.txt'
4. If connection requests are sent/accepted, they can be seen in 'src/InCollege-Connections.txt'
5. If a job is created, it can be seen in 'src/InCollege-Jobs.txt'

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

## Sprint 6 New Functionality

1. Job Posting Option:
The "Job search/internship" option, which was previously an "under
construction" message, will now become functional. When a user selects this option, they should be presented with a choice to either
"Post a Job/Internship" or "Browse Jobs/Internships" (the latter will remain
"under construction" for this week).
2. Capturing Job Details:
If the user chooses to "Post a Job/Internship," the system should prompt them to enter the following details for the listing:
- Job Title: (Required, e.g., "Software Intern," "Data Analyst")
- Description: (Required, a brief text description of the role)
- Employer: (Required, the name of the company or organization)
- Location: (Required, e.g., "Remote," "New York, NY")
- Salary (Optional): (e.g., "$50,000/year," "$25/hour")


## Preparing your input for Sprint 6

The precise input format is in `src/InCollege-Input.txt` file, copy paste it into `src/InCollege-Test.txt` and after running output will appear in `src/InCollege-Output.txt`.

This is the InCollege-SampleOutput.txt file content below.

As you can see numbers are used to nagivate the initial menu items and after login menu items. Once a user has logged in they can choose the second option to search for other users by their full name. The fifth option is to view their own profile. Once a user has entered the first and last name of the user they are searching for, if a user with that exact name exists, their full profile will be displayed.

To view profile, press 5. To find someone you know, press 2. To view sent connection requests, press 7. To view incoming connection requests, press 6. Then to accept given request press 1, to decline 2. To view your Network press 8

To create or view Jobs, press 1. After that to post a Job, press 1. You will be promted all of the job fields 1 by 1. If you exceed the character limit, or input nothing, you will be prompted to fill out the prompt again. To view jobs, press 2. To return to Main Menu, press 3.


```
Welcome to InCollege!
1. Log In
2. Create New Account
Enter your choice:
1
You selected Log In.
Please enter your username:
testAccount
Please enter your password:
Five!0000
You have successfully logged in. Welcome, testAccount!
You are on the main page
Select one of these options
     1.Job search/internship
     2.Find someone you know
     3.Learn a new skill
     4.Create/Edit My Profile
     5.View My Profile
     6.View Incoming Connection Requests
     7.View Sent Connection Requests
     8.View My Network
1
You selected Job search/internship.
--- Job Search/Internship ---
1. Post a Job/Internship
2. Browse Jobs/Internships
3. Return to Main Menu
Enter your choice:
1
You selected Post a Job/Internship.
--- Post a Job/Internship ---
Enter Job Title (required, max 50 chars):
Sample Job
Enter Job Description (required, max 250 chars):
Sample job Description
Enter Employer (required, max 25 chars):
Sample job Company
Enter Location (required, max 25 chars):
Sample job Location
Enter Salary (optional, max 40 chars, blank to skip):
Sample job Salary
Job posted successfully!
--- Job Search/Internship ---
1. Post a Job/Internship
2. Browse Jobs/Internships
3. Return to Main Menu
Enter your choice:
2
You selected Browse Jobs/Internships.
under construction
--- Job Search/Internship ---
1. Post a Job/Internship
2. Browse Jobs/Internships
3. Return to Main Menu
Enter your choice:
Thank you for using InCollege. Goodbye!
```



