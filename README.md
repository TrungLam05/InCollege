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
cobc -x -free -o bin/InCollege src/InCollege.cob bin/SendRequest.o bin/ViewRequests.o bin/ViewNetwork.o bin/Jobs.o bin/BrowseJobs.o bin/ApplyJob.o bin/ViewApplications.o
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
src/Jobs              # Stores code related to Jobs functionality
src/Profiles         # Stores code related to Profiles functionality
```

## Sprint 7 New Functionality

1. Job/Internship Browse:
- The "Browse Jobs/Internships" option, which was previously an "under
construction" message, will now become fully functional.
- When a user selects this option, the system should display a list of all available
job and internship postings that have been created.
- Each listing should show at least the Job Title, Employer, and Location to provide
a quick overview.
2. Viewing Full Job Details:
- Users should be able to select a specific job listing from the browsed list to view
its full details (Job Title, Description, Employer, Location, and Salary if provided).
3. Simulated Application Process:
- When viewing the full details of a job, the system should present an option to
"Apply for this Job."
- When a user chooses to apply, the system should simply register their interest.
For this alpha version, a complex application process (like uploading resumes or
cover letters) is not required.
- The system should record that the logged-in user has "applied" to this specific
job. This data should persist.
- The user should receive a confirmation message that their application has been
submitted (e.g., "Your application for [Job Title] at [Employer] has been
submitted.").
4. Job Application Summary Report Generation:
- After successfully applying for a job, or from a new option in the "Job
Search/Internship Menu" (e.g., "View My Applications"), the user can request a
report.
- This report will list all job/internship postings that the currently logged-in user
has applied for.
- For each application, the report should display:
1. The Job Title
2. The Employer
3. The Location
4. (Optional but good) A unique identifier for the application or the job.
- The report should include a simple header (e.g., "Your Job Applications") and
potentially a count of total applications.
- This report output must adhere to the standard I/O
requirements: displayed on screen and written to the output file.


## Preparing your input for Sprint 7

The precise input format is in `src/InCollege-Input.txt` file, copy paste it into `src/InCollege-Test.txt` and after running output will appear in `src/InCollege-Output.txt`.

This is the InCollege-SampleOutput.txt file content below.

As you can see numbers are used to nagivate the initial menu items and after login menu items. Once a user has logged in they can choose the second option to search for other users by their full name. The fifth option is to view their own profile. Once a user has entered the first and last name of the user they are searching for, if a user with that exact name exists, their full profile will be displayed.

To view profile, press 5. To find someone you know, press 2. To view sent connection requests, press 7. To view incoming connection requests, press 6. Then to accept given request press 1, to decline 2. To view your Network press 8

To navigate to creating Jobs, press 1. After that to post a Job, press 1. You will be promted all of the job fields 1 by 1. If you exceed the character limit, or input nothing, you will be prompted to fill out the prompt again. To view jobs, press 2. To return to Main Menu, press 3.

To navigate to viewing applications, press 1 and then 3. To view again press 1, to return to Job Search Menu press 2.

To navigate to browsing jobs, press 1 and then 2. To view job details, enter the job number. To apply for the job, press 1. To return to job listings, press 2.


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
1
You selected Job search/internship.
--- Job Search/Internship ---
1. Post a Job/Internship
2. Browse Jobs/Internships
3. View My Applications
4. Return to Main Menu
Enter your choice:
2
You selected Browse Jobs/Internships.
--- Available Job Listings ---
1. Software Engineering Intern at Tech Innovations Inc (San Francisco, CA)
2. Data Analyst at DataCorp (Remote)
3. Marketing Intern at StartupXYZ (New York, NY)
4. DevOps Engineer at CloudTech Solutions (Austin, TX)
5. Software Developer at TechCo (Seattle, WA)
6. Project Manager at Acme Corp (Chicago, IL)
7. Software Engineering Intern at Tech Innovations Inc (San Francisco, CA)
8. Project Manager at Acme Corp (Chicago, IL)
9. Marketing Intern at StartupXYZ (New York, NY)
10. DevOps Engineer at CloudTech Solutions (Austin, TX)
11. Data Analyst at DataCorp (Remote)
12. Data Analyst at DataCorp (Remote)
13. Data Analyst at DataCorp (Remote)
14. Finance Intern at StartupXYZ (New York, NY)
15. Marine Biologist at CloudTech Solutions (Austin, TX)
16. Teacher at Educate Inc (Miami, FL)
17. Software Engineering Intern at Tech Innovations Inc (San Francisco, CA)
18. Finance Intern at StartupXYZ (New York, NY)
19. Marine Biologist at CloudTech Solutions (Austin, TX)
20. Teacher at Educate Inc (Miami, FL)
21. Data Analyst at DataCorp (Remote)
22. Cybersecurity Intern at Premier Defense (Tampa, FL)
23. Software Intern at Software Company (Denver, CO)
24. Sample Job at Sample job Company (Sample job Location)
25. Sample Job at Sample job Company (Sample job Location)
26. Sample Job at Sample job Company (Sample job Location)
27. Sample Job at Sample job Company (Sample job Location)
28. Sample Job at Sample job Company (Sample job Location)
29. Sample Job at Sample job Company (Sample job Location)
30. Sample Job at Sample job Company (Sample job Location)
31. Sample Job at Sample job Company (Sample job Location)
32. Sample Job at Sample job Company (Sample job Location)
33. Sample Job at Sample job Company (Sample job Location)
34. Sample Job at Sample job Company (Sample job Location)
35. Sample Job at Sample job Company (Sample job Location)
36. Sample Job at Sample job Company (Sample job Location)
37. Sample Job at Sample job Company (Sample job Location)
-----------------------------
Enter job number to view details, or 0 to go back:
4
--- Job Details ---
Title: DevOps Engineer
Description: Manage CI/CD pipelines and cloud infrastructure
Employer: CloudTech Solutions
Location: Austin, TX
Salary: $85,000/year
-----------------------------
1. Apply for this job
2. Back to job listings
Enter your choice:
1
Your application for DevOps Engineer at CloudTech Solutions has been submitted.
--- Available Job Listings ---
1. Software Engineering Intern at Tech Innovations Inc (San Francisco, CA)
2. Data Analyst at DataCorp (Remote)
3. Marketing Intern at StartupXYZ (New York, NY)
4. DevOps Engineer at CloudTech Solutions (Austin, TX)
5. Software Developer at TechCo (Seattle, WA)
6. Project Manager at Acme Corp (Chicago, IL)
7. Software Engineering Intern at Tech Innovations Inc (San Francisco, CA)
8. Project Manager at Acme Corp (Chicago, IL)
9. Marketing Intern at StartupXYZ (New York, NY)
10. DevOps Engineer at CloudTech Solutions (Austin, TX)
11. Data Analyst at DataCorp (Remote)
12. Data Analyst at DataCorp (Remote)
13. Data Analyst at DataCorp (Remote)
14. Finance Intern at StartupXYZ (New York, NY)
15. Marine Biologist at CloudTech Solutions (Austin, TX)
16. Teacher at Educate Inc (Miami, FL)
17. Software Engineering Intern at Tech Innovations Inc (San Francisco, CA)
18. Finance Intern at StartupXYZ (New York, NY)
19. Marine Biologist at CloudTech Solutions (Austin, TX)
20. Teacher at Educate Inc (Miami, FL)
21. Data Analyst at DataCorp (Remote)
22. Cybersecurity Intern at Premier Defense (Tampa, FL)
23. Software Intern at Software Company (Denver, CO)
24. Sample Job at Sample job Company (Sample job Location)
25. Sample Job at Sample job Company (Sample job Location)
26. Sample Job at Sample job Company (Sample job Location)
27. Sample Job at Sample job Company (Sample job Location)
28. Sample Job at Sample job Company (Sample job Location)
29. Sample Job at Sample job Company (Sample job Location)
30. Sample Job at Sample job Company (Sample job Location)
31. Sample Job at Sample job Company (Sample job Location)
32. Sample Job at Sample job Company (Sample job Location)
33. Sample Job at Sample job Company (Sample job Location)
34. Sample Job at Sample job Company (Sample job Location)
35. Sample Job at Sample job Company (Sample job Location)
36. Sample Job at Sample job Company (Sample job Location)
37. Sample Job at Sample job Company (Sample job Location)
-----------------------------
Enter job number to view details, or 0 to go back:
0
--- Job Search/Internship ---
1. Post a Job/Internship
2. Browse Jobs/Internships
3. View My Applications
4. Return to Main Menu
Enter your choice:
3
You selected View My Applications.
--- Your Job Applications ---
Total Applications: 1
-----------------------------
Application #1
  Job ID: 004
  Title: DevOps Engineer
  Employer: CloudTech Solutions
  Location: Austin, TX
-----------------------------
1. View report again
2. Return to Job Search Menu
Enter your choice:
Thank you for using InCollege. Goodbye!
```



