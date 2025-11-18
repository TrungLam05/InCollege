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
cobc -c -free -o bin/BrowseJobs.o src/BrowseJobs.cob
cobc -c -free -o bin/ApplyJob.o src/ApplyJob.cob
cobc -c -free -o bin/ViewApplications.o src/ViewApplications.cob
cobc -c -free -o bin/SendMessage.o src/SendMessage.cob
cobc -c -free -o bin/ViewMessages.o src/ViewMessages.cob
cobc -x -free -o bin/InCollege src/InCollege.cob bin/SendRequest.o bin/ViewRequests.o bin/ViewNetwork.o bin/Jobs.o bin/BrowseJobs.o bin/ApplyJob.o bin/ViewApplications.o bin/SendMessage.o bin/ViewMessages.o
./bin/InCollege
```
6. The compiled program will be placed in `bin/` and run in the VS Code terminal. Outputs generated can be found in `src/InCollege-Output.txt`. Accounts are stored in `src/InCollege-Accounts.txt` and profile are stored in `src/InCollege-Profiles.txt`. If you are trying to imitate a program that did not have any accounts yet, please delete the contents inside of the `src/InCollege-Accounts.txt` and `src/InCollege-Profiles.txt`. Pending and accepted connection requests are stored in `src/InCollege-Connections.txt`. Create jobs are stored in `src/InCollege-Jobs.txt` and are associated with users that added them. Job applications are stored in `src/InCollege-Applications.txt` and are attached to the user who sent them.

## After Running ##
1. Output file can be found in 'src/InCollege-Output.txt'
2. If account is created, new account can be seen in 'src/InCollege-Accounts.txt'
3. If profile is created, it is in 'src/InCollege-Profiles.txt'
4. If connection requests are sent/accepted, they can be seen in 'src/InCollege-Connections.txt'
5. If a job is created, it can be seen in 'src/InCollege-Jobs.txt'
6. If a job application is sent, it can be seen in 'src/InCollege-Applications.txt'
7. If a message is sent, it can be seen in 'src/Incollege-Messages.txt'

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
src/Jobs               # Stores code related to Jobs functionality
src/Profiles           # Stores code related to Profiles functionality
src/Message            # Stores code related to Messaging functionality
```

## Sprint 9 New Functionality - View My Message

1. Messaging Option:
- A new option "Messages" has been added to the main post-login menu
- When a user selects this option, they will be presented with two options: "Send a New Message" and "View My Messages"
- "View My Messages" is now fully implemented and allows users to view messages they have received from other users
2. Recipient Selections:
- When a user chooses "Send a New Message," they should first be prompted to
enter the username of the intended recipient
- A user should only be able to send a message to someone they are already connected with. If the entered username is not a recognized connaction a mesage
will be displayed "You can only message users you are connected with
3. Message Content Input:
- Once a valid, connected recipient is identified, the system should prompt the
sender to enter the content of their message
- The message content should be free-form text and cannot exceed 200 characters
4. Message Persistence:
- All sent messages will be saved persistently. This means they will be stored
in a way that allows them to be retrieved by the recipient even after the
application is closed and reopened
- The stored message will include:
  - Sender's Username
  - Recipient's Username
  - Message Content
5. Viewing Received Messages:
- When a user selects "View My Messages," they will see a list of all messages they have received
- Each message displays:
     - Sender's Username
     - Message Content
     - Timestamp of when the message was sent
- Messages are displayed in chronological order
- If the user has no messages, the system will display "You have no messages at this time."

## Preparing your input for Sprint 9

The precise input format is in `src/InCollege-Input.txt` file, copy paste it into `src/InCollege-Test.txt` and after running output will appear in `src/InCollege-Output.txt`.

This is the InCollege-SampleOutput.txt file content below.

As you can see numbers are used to nagivate the initial menu items and after login menu items. Once a user has logged in they can choose the second option to search for other users by their full name. The fifth option is to view their own profile. Once a user has entered the first and last name of the user they are searching for, if a user with that exact name exists, their full profile will be displayed.

To view profile, press 5. To find someone you know, press 2. To view sent connection requests, press 7. To view incoming connection requests, press 6. Then to accept given request press 1, to decline 2. To view your Network press 8

To navigate to creating Jobs, press 1. After that to post a Job, press 1. You will be promted all of the job fields 1 by 1. If you exceed the character limit, or input nothing, you will be prompted to fill out the prompt again. To view jobs, press 2. To return to Main Menu, press 3.

To navigate to viewing applications, press 1 and then 3. To view again press 1, to return to Job Search Menu press 2.

To navigate to browsing jobs, press 1 and then 2. To view job details, enter the job number. To apply for the job, press 1. To return to job listings, press 2.

To send a message, you must first press 9 to enter the Messages menu. You must then press 1 and enter the name of the who you would like to send the message to. If you enter an appropriate user with who you are connected to, you will then enter your message
text.

To view your received messages, you must first press 9 to enter the Messages menu. You must then press 2 to view your messages.


```
Welcome to InCollege!
1. Log In
2. Create New Account
Enter your choice:
1
You selected Log In.
Please enter your username:
testAccount3
Please enter your password:
Password2!
You have successfully logged in. Welcome, testAccount3!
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
     9.Messages
9
You selected Messages.
Select one of these options
     1.Send a New Message
     2.View My Messages
     3.Return to Main Menu
2
You selected View My Messages.
--- Your Messages ---
From: testAccount2
Message: Good message
Sent: 2025-11-03 01:41:59
------------------------------
From: testAccount2
Message: Good message
Sent: 2025-11-03 01:44:00
------------------------------
From: testAccount2
Message: Good message
Sent: 2025-11-03 01:44:23
------------------------------
From: testAccount2
Message: Good message
Sent: 2025-11-03 02:25:05
------------------------------
From: testAccount2
Message: This message is exactly one hundred characters long and will be used to test the messaging system ok
Sent: 2025-11-03 06:16:31
------------------------------
From: testAccount2
Message: Good message
Sent: 2025-11-03 20:59:51
------------------------------
From: testAccount2
Message: This is a test message for the InCollege messaging system and it is designed to be exactly two hundred characters long to verify that the maximum length validation works correctly as expected!
Sent: 2025-11-03 21:03:48
------------------------------
From: testAccount2
Message: This is a test message for the InCollege messaging system. It contains exactly one hundred and fifty characters to verify proper message storage.
Sent: 2025-11-03 21:05:13
------------------------------
From: testAccount2
Message: A
Sent: 2025-11-03 21:07:34
------------------------------
From: testAccount2
Message: First message
Sent: 2025-11-03 21:09:20
------------------------------
From: testAccount2
Message: Second message
Sent: 2025-11-03 21:09:20
------------------------------
From: testAccount2
Message: Hey!
Sent: 2025-11-03 21:14:04
------------------------------
From: testAccount2
Message: This is a test message for the InCollege messaging system. It contains exactly one hundred and fifty characters to verify proper message storage.
Sent: 2025-11-04 02:42:13
------------------------------
From: testAccount2
Message: This is a test message for the InCollege messaging system and it is designed to be exactly two hundred characters long to verify that the maximum length validation works correctly as expected!
Sent: 2025-11-04 02:43:26
------------------------------
From: testAccount2
Message: Hello!
Sent: 2025-11-07 06:33:01
------------------------------
Select one of these options
     1.Send a New Message
     2.View My Messages
     3.Return to Main Menu
Thank you for using InCollege. Goodbye!
```






