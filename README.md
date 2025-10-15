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
cobc -x -free -o bin/InCollege src/InCollege.cob bin/SendRequest.o bin/ViewRequests.o bin/ViewNetwork.o
./bin/InCollege
```
6. The compiled program will be placed in `bin/` and run in the VS Code terminal. Outputs generated can be found in `src/InCollege-Output.txt`. Accounts are stored in `src/InCollege-Accounts.txt` and profile are stored in `src/InCollege-Profiles.txt`. If you are trying to imitate a program that did not have any accounts yet, please delete the contents inside of the `src/InCollege-Accounts.txt` and `src/InCollege-Profiles.txt`. Pending and accepted connection requests are stored in `src/InCollege-Connections.txt`.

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

## Sprint 5 New Functionality

1. View pending connection requests
Users can now view their incoming connection requests through the "View Incoming Connection Requests" option. If there are any pending connection requests, the user will see a list of names of users who have sent them connection requests and will be given an option to accept or decline request. If there are no pending requests, an appropriate message will be displayed.

2. Accept or reject individual pending requests
Youser will be able to accept or decline each pending request. When accepted people will be displayed in connections

3. View a list of their established connections.
Users can now view their established connections through the "View My Network" option.


## Preparing your input for Sprint 5

The precise input format is in `src/InCollege-Input.txt` file, copy paste it into `src/InCollege-Test.txt` and after running output will appear in `src/InCollege-Output.txt`.

This is the InCollege-SampleOutput.txt file content below.

As you can see numbers are used to nagivate the initial menu items and after login menu items. Once a user has logged in they can choose the second option to search for other users by their full name. The fifth option is to view their own profile. Once a user has entered the first and last name of the user they are searching for, if a user with that exact name exists, their full profile will be displayed.

To view profile, press 5. To find someone you know, press 2. To view sent connection requests, press 7. To view incoming connection requests, press 6. Then to accept given request press 1, to decline 2. To view your Network press 8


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
6
You selected View Incoming Connection Requests
--- Incoming Connection Requests ---
Request from: Mayla Smith
1. Accept
2. Reject
Enter your choice for Mayla Smith:
1
Connection request from Mayla Smith accepted!
Request from: Tona Preacher
1. Accept
2. Reject
Enter your choice for Tona Preacher:
1
Connection request from Tona Preacher accepted!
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
7
--- Sent Connection Requests ---
You sent a connection request to John Doe
You sent a connection request to Laya Preacher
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
8
You selected View My Network.
--- Your Network ---
Connected with: Mayla Smith
Connected with: Tona Preacher
--------------------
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
Thank you for using InCollege. Goodbye!
```



