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
cobc -x -free -o bin/InCollege src/InCollege.cob bin/SendRequest.o bin/ViewRequests.o
./bin/InCollege
```
6. The compiled program will be placed in `bin/` and run in the VS Code terminal. Outputs generated can be found in `src/InCollege-Output.txt`. Accounts are stored in `src/InCollege-Accounts.txt` and profile are stored in `src/InCollege-Profiles.txt`. If you are trying to imitate a program that did not have any accounts yet, please delete the contents inside of the `src/InCollege-Accounts.txt` and `src/InCollege-Profiles.txt`. Pending and accepted connection requests are stored in `src/InCollege-Connections.txt`.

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
4. If connection requests are sent/accepted, they can be seen in 'src/InCollege-Connections.txt'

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

## Sprint 4 New Functionality

1. Sending Connection Requests
After successfully searching and viewing another user's profile, users can now send connection requests to them through the "Send Connection Request" option. A user should only be able to send a connection request fo someone they are not already connected with and have not already sent a connection request to.

2. Viewing Incoming Connection Requests
Users can now view their incoming connection requests through the "View Incoming Connection Requests" option. If there are any pending connection requests, the user will see a list of names of users who have sent them connection requests. If there are no pending requests, an appropriate message will be displayed.

3. Viewing Sent Connection Requests
Users can now view their sent connection requests through the "View Sent Connection Requests" option. If there are any pending sent requests, the user will see a list of names of users to whom they have sent connection requests. If there are no pending sent requests, an appropriate message will be displayed.


## Preparing your input for Sprint 4

The precise input format is in `src/InCollege-Input.txt` file, copy paste it into `src/InCollege-Test.txt` and after running output will appear in `src/InCollege-Output.txt`.

This is the InCollege-SampleOutput.txt file content below.

As you can see numbers are used to nagivate the initial menu items and after login menu items. Once a user has logged in they can choose the second option to search for other users by their full name. The fifth option is to view their own profile. Once a user has entered the first and last name of the user they are searching for, if a user with that exact name exists, their full profile will be displayed.

To view profile, press 5. To find someone you know, press 2. To view sent connection requests, press 7. To view incoming connection requests, press 6.

To send a connection request, after viewing the profile of the user you searched for, press 1.
```
Welcome to InCollege!
1. Log In
2. Create New Account
Enter your choice:
1
You selected Log In.
Please enter your username:
LALALALA
Please enter your password:
Five!0000
You have successfully logged in. Welcome, LALALALA!
You are on the main page
Select one of these options
     1.Job search/internship
     2.Find someone you know
     3.Learn a new skill
     4.Create/Edit My Profile
     5.View My Profile
     6.View Incoming Connection Requests
     7.View Sent Connection Requests
7
--- Sent Connection Requests ---
You have no pending sent connection requests at this time.
You are on the main page
Select one of these options
     1.Job search/internship
     2.Find someone you know
     3.Learn a new skill
     4.Create/Edit My Profile
     5.View My Profile
     6.View Incoming Connection Requests
     7.View Sent Connection Requests
2
You selected Find someone you know.
--- Find Someone You Know ---
Enter the full name of the person you are looking for:
John Doe
--- Profile Found ---
Name: John Doe
University: USF
Graduation Year: 2025
Major: Computer Science
About Me: N/A
Experience #1: N/A
Experience #2: N/A
Experience #3: N/A
Degree #1: N/A
Degree #2: N/A
Degree #3: N/A
-------------------------
1. Send Connection Request
2. Return to Main Menu
Enter your choice:
1
Connection request sent to John Doe
You are on the main page
Select one of these options
     1.Job search/internship
     2.Find someone you know
     3.Learn a new skill
     4.Create/Edit My Profile
     5.View My Profile
     6.View Incoming Connection Requests
     7.View Sent Connection Requests
Thank you for using InCollege. Goodbye!
```



