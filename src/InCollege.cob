*> This is free-form
IDENTIFICATION DIVISION.
PROGRAM-ID. INCOLLEGE.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
*> Input file to input data to test the program
    SELECT INPUT-FILE ASSIGN TO "src/InCollege-Test.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS IN-STAT.
*> Output file to store program output for testing
    SELECT OUTPUT-FILE ASSIGN TO "src/InCollege-Output.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS OUT-STAT.

*> File to store user accounts
    SELECT ACCOUNTS-FILE ASSIGN TO "src/InCollege-Accounts.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS ACC-STAT.

*> File to store user profiles
    SELECT PROFILES-FILE ASSIGN TO "src/InCollege-Profiles.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS PRO-STAT.

    SELECT CONNECTIONS-FILE ASSIGN TO "src/InCollege-Connections.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS CONN-STAT.

    SELECT TEMP-CONNECTIONS-FILE ASSIGN TO "src/InCollege-Temp-Connections.txt"
        ORGANIZATION IS LINE SEQUENTIAL.
    SELECT JOBS-FILE ASSIGN TO "src/InCollege-Jobs.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS JOBS-STAT.
    SELECT MESSAGES-FILE ASSIGN TO "src/InCollege-Messages.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS MESSAGES-STAT.
DATA DIVISION.
FILE SECTION.
FD  INPUT-FILE EXTERNAL.
01  IN-REC                  PIC X(512).
FD  OUTPUT-FILE EXTERNAL.
01  OUT-REC                 PIC X(512).
FD  ACCOUNTS-FILE.
01  ACC-REC.
    05 ACC-USERNAME        PIC X(20).
    05 ACC-PASSWORD        PIC X(50).
FD  PROFILES-FILE.
01  PRO-REC.
    05 PRO-USERNAME        PIC X(20).
    05 PRO-FIRST-NAME      PIC X(40).
    05 PRO-LAST-NAME       PIC X(40).
    05 PRO-UNIVERSITY      PIC X(60).
    05 PRO-GRAD-YEAR       PIC 9(4).
    05 PRO-MAJOR           PIC X(60).
    05 PRO-ABOUT-ME        PIC X(200).

    05 PRO-EXPERIENCE.
        10 PRO-JOB          OCCURS 3 TIMES.
            15 PRO-JOB-TITLE        PIC X(40) VALUE SPACES.
            15 PRO-JOB-COMPANY     PIC X(40) VALUE SPACES.
            15 PRO-JOB-DURATION    PIC X(11) VALUE 0.
            15 PRO-JOB-DESCRIPTION  PIC X(200) VALUE SPACES.
    05 PRO-EDUCATION.
        10 PRO-DEGREE        OCCURS 3 TIMES.
            15 PRO-DEGREE-TITLE        PIC X(40) VALUE SPACES.
            15 PRO-DEGREE-SCHOOL       PIC X(40) VALUE SPACES.
            15 PRO-DEGREE-YEARS        PIC X(9) VALUE SPACES.
FD CONNECTIONS-FILE.
01 CONN-REC.
   05 SENDER-NAME        PIC X(80).
   05 RECIPIENT-NAME     PIC X(80).
   05 REQ-STATUS         PIC X(10).

FD TEMP-CONNECTIONS-FILE.
01 TEMP-REC.
   05 TEMP-SENDER-NAME        PIC X(80).
   05 TEMP-RECIPIENT-NAME     PIC X(80).
   05 TEMP-REQ-STATUS         PIC X(10).

FD JOBS-FILE.
01 JOBS-REC.
   05 JOB-POSTER        PIC X(20).
   05 JOB-TITLE         PIC X(60).
   05 JOB-DESCRIPTION   PIC X(200).
   05 JOB-EMPLOYER      PIC X(60).
   05 JOB-LOCATION      PIC X(60).
   05 JOB-SALARY        PIC X(40).
FD MESSAGES-FILE.
01 MESSAGES-REC.
   05 MSG-SENDER        PIC X(20).
   05 MSG-RECIPIENT     PIC X(20).
   05 MSG-MESSAGE       PIC X(200).
   05 MSG-TIMESTAMP     PIC X(20).
   05 MSG-STATUS        PIC X(10).
WORKING-STORAGE SECTION.

*> File status variables
01  IN-STAT                 PIC XX VALUE ZEROS.
01  OUT-STAT                PIC XX VALUE ZEROS.
01  ACC-STAT                PIC XX VALUE ZEROS.
01  PRO-STAT                PIC XX VALUE ZEROS.
01  MESSAGES-STAT           PIC XX VALUE ZEROS.

*> Input/Output control variables
01  WS-LINE                 PIC X(512) VALUE SPACES.
01  WS-INPUT-LINE           PIC X(512) VALUE SPACES.
01  EOF-INPUT               PIC X VALUE 'N'.
01  WS-VALID-INPUT  PIC X(01) VALUE 'N'.

*> Menu variables
01  MAIN-CHOICE               PIC X(10) VALUE SPACES.
01  WS-FINDCHOICE           PIC X(10) VALUE SPACES.
01  WS-REQUEST-TYPE         PIC X(10) VALUE SPACES.

*> Table for user accounts, with limit of 5 accounts
01  USER-COUNT               PIC 9 VALUE 0.
01  USER-TABLE.
    05  USER-ENTRY OCCURS 5 TIMES.
        10 USERNAME          PIC X(20).
        10 PASSWORD          PIC X(50).

*> Message variables
01 WS-MESSAGE-CONTENT    PIC X(200) VALUE SPACES.
01 WS-CURRENT-DATE.
   05 WS-YEAR           PIC 9(4).
   05 WS-MONTH          PIC 9(2).
   05 WS-DAY            PIC 9(2).
01 WS-CURRENT-TIME.
   05 WS-HOUR           PIC 9(2).
   05 WS-MINUTE         PIC 9(2).
   05 WS-SECOND         PIC 9(2).
01 WS-TIMESTAMP         PIC X(20).

*> Table for user profiles, with limit of 5 profiles
01  PROFILE-TABLE.
    05  PROFILE-ENTRY OCCURS 5 TIMES.
        10 P-USERNAME        PIC X(20).
        10 P-FIRST-NAME      PIC X(40).
        10 P-LAST-NAME       PIC X(40).
        10 P-UNIVERSITY      PIC X(60).
        10 P-GRAD-YEAR       PIC 9(4).
        10 P-MAJOR           PIC X(60).
        10 P-ABOUT-ME        PIC X(200).

        10 P-EXPERIENCE.
            15 P-JOB OCCURS 3 TIMES.
                20 P-JOB-TITLE        PIC X(40) VALUE SPACES.
                20 P-JOB-COMPANY     PIC X(40) VALUE SPACES.
                20 P-JOB-DURATION    PIC X(11) VALUE SPACES.
                20 P-JOB-DESCRIPTION  PIC X(200) VALUE SPACES.
        10 P-EDUCATION.
            15 P-DEGREE OCCURS 3 TIMES.
                20 P-DEGREE-TITLE        PIC X(40) VALUE SPACES.
                20 P-DEGREE-SCHOOL       PIC X(40) VALUE SPACES.
                20 P-DEGREE-YEARS        PIC X(9) VALUE SPACES.

*> Indexing variables
01  IDX                    PIC 9 VALUE 0.
01 SEARCH-IDX PIC 9 VALUE 0.
01  WS-USERNAME           PIC X(20) VALUE SPACES.
01  WS-PASSWORD           PIC X(50) VALUE SPACES.

*> Student Profile variables
01  USER-PROFILE.
    05  WS-FIRST-NAME         PIC X(40) VALUE SPACES.
    05  WS-LAST-NAME          PIC X(40) VALUE SPACES.
    05  WS-UNIVERSITY         PIC X(60) VALUE SPACES.
    05  WS-GRAD-YEAR          PIC 9(4) VALUE 0.
    05  WS-MAJOR              PIC X(60) VALUE SPACES.
    05  WS-ABOUT-ME           PIC X(200) VALUE SPACES.

    05  WS-EXPERIENCE.
        10 WS-JOB          OCCURS 3 TIMES.
            15 WS-JOB-TITLE        PIC X(40) VALUE SPACES.
            15 WS-JOB-COMPANY     PIC X(40) VALUE SPACES.
            15 WS-JOB-DURATION    PIC X(11) VALUE SPACES.
            15 WS-JOB-DESCRIPTION  PIC X(200) VALUE SPACES.
    05 WS-EDUCATION.
        10 WS-DEGREE          OCCURS 3 TIMES.
            15 WS-DEGREE-TITLE        PIC X(40) VALUE SPACES.
            15 WS-DEGREE-SCHOOL       PIC X(40) VALUE SPACES.
            15 WS-DEGREE-YEARS        PIC X(9) VALUE SPACES.

*> Flag variables
01  FOUND-NAME          PIC X VALUE 'N'.
01  VALID-USERNAME     PIC X VALUE 'N'.

*> Password validation variables
01  PASSWORD-LENGTH    PIC 99 VALUE 0.
01  HAS-UPPERCASE      PIC X VALUE 'N'.
01  HAS-DIGIT          PIC X VALUE 'N'.
01  HAS-SPECIAL       PIC X VALUE 'N'.
01  I                 PIC 99 VALUE 0.
01  I-DISPLAY         PIC Z9.
01  CHAR             PIC X VALUE SPACE.
01 HAS-SPACE      PIC X VALUE 'N'.

01 WS-SEARCH-NAME     PIC X(81) VALUE SPACES.
01 WS-FOUND-USER      PIC X VALUE 'N'.
01 WS-FOUND-IDX       PIC 9 VALUE 0.
01 WS-FULL-NAME       PIC X(81) VALUE SPACES.
01 WS-OLD-NAME       PIC X(81) VALUE SPACES.
01 WS-NEW-NAME       PIC X(81) VALUE SPACES.
01 EOF-CONN        PIC X VALUE 'N'.
01 CONN-STAT       PIC XX VALUE SPACES.
01 TEMP-STAT       PIC XX VALUE SPACES.

01 JOBS-STAT       PIC XX VALUE SPACES.
PROCEDURE DIVISION.
    PERFORM OPEN-FILES
    PERFORM LOAD-ACCOUNTS
    PERFORM LOAD-PROFILES
    MOVE "Welcome to InCollege!" TO WS-LINE
    PERFORM WRITE-LN
    PERFORM MAIN-MENU
    MOVE "Thank you for using InCollege. Goodbye!" TO WS-LINE
    PERFORM WRITE-LN
    PERFORM CLOSE-FILES
    STOP RUN.

*>Open and close files
OPEN-FILES.
    OPEN INPUT  INPUT-FILE ACCOUNTS-FILE
         OUTPUT OUTPUT-FILE.
    *>Handle file open errors
    IF ACC-STAT = "35"
         CLOSE ACCOUNTS-FILE
    *> There is no point to even trying to open the profiles file if accounts file is not there
    ELSE
         OPEN INPUT PROFILES-FILE
    END-IF.
    IF PRO-STAT = "35"
         CLOSE PROFILES-FILE
    END-IF.
    OPEN INPUT JOBS-FILE.
    IF JOBS-STAT = "35"
        CLOSE JOBS-FILE
    END-IF.

CLOSE-FILES.
    PERFORM SAVE-ACCOUNTS
    PERFORM SAVE-PROFILES
    CLOSE INPUT-FILE OUTPUT-FILE JOBS-FILE.

*> Print a line to the output file and the console
WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.

*> Read the next line from the input file
READ-NEXT.
    READ INPUT-FILE
        AT END MOVE 'Y' TO EOF-INPUT
        NOT AT END
            MOVE IN-REC TO WS-INPUT-LINE
            MOVE WS-INPUT-LINE TO WS-LINE
            PERFORM WRITE-LN
    END-READ.
    exit paragraph.

UNDER-CONSTRUCTION.
    MOVE SPACES TO WS-LINE
    MOVE "under construction" TO WS-LINE
    PERFORM WRITE-LN
    EXIT PARAGRAPH.
MAIN-MENU.
    PERFORM UNTIL EOF-INPUT = 'Y'
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        MOVE SPACES TO WS-LINE
        MOVE "1. Log In" TO WS-LINE
        PERFORM WRITE-LN
        MOVE SPACES TO MAIN-CHOICE
        MOVE "2. Create New Account" TO WS-LINE
        PERFORM WRITE-LN
        MOVE SPACES TO MAIN-CHOICE
        MOVE "Enter your choice: " TO WS-LINE
        PERFORM WRITE-LN
        MOVE SPACES TO MAIN-CHOICE
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        MOVE WS-INPUT-LINE TO MAIN-CHOICE
            IF MAIN-CHOICE = "1"
            MOVE "You selected Log In." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM LOGIN-USER
            MOVE SPACES TO MAIN-CHOICE
        ELSE IF MAIN-CHOICE = "2"
            MOVE "You selected Create New Account." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM CREATE-ACCOUNT
            MOVE SPACES TO MAIN-CHOICE
            ELSE IF MAIN-CHOICE = "6"
                CALL "ViewRequests" USING PRO-FIRST-NAME PRO-LAST-NAME WS-REQUEST-TYPE EOF-INPUT
                IF EOF-INPUT = 'Y'
                    EXIT PERFORM
                END-IF
            ELSE IF MAIN-CHOICE = "7"
                CALL "ViewRequests" USING PRO-FIRST-NAME PRO-LAST-NAME WS-REQUEST-TYPE EOF-INPUT
                IF EOF-INPUT = 'Y'
                    EXIT PERFORM
                END-IF
            ELSE IF MAIN-CHOICE = "8"
                CALL "ViewNetwork" USING PRO-FIRST-NAME PRO-LAST-NAME
                IF EOF-INPUT = 'Y'
                    EXIT PERFORM
                END-IF
        ELSE
            MOVE "Invalid choice." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    END-PERFORM.

*> Load user accounts from the accounts file
LOAD-ACCOUNTS.
    MOVE 0 TO USER-COUNT
    IF ACC-STAT NOT = "35"
        PERFORM UNTIL 1=2
            READ ACCOUNTS-FILE
               AT END EXIT PERFORM
               NOT AT END
                   IF USER-COUNT < 5
                       ADD 1 TO USER-COUNT
                       MOVE ACC-USERNAME TO USERNAME(USER-COUNT)
                       MOVE ACC-PASSWORD TO PASSWORD(USER-COUNT)
                   END-IF
            END-READ
        END-PERFORM
        CLOSE ACCOUNTS-FILE
    END-IF.

*> Load user profiles from the profiles file
LOAD-PROFILES.
    IF PRO-STAT NOT = "35"
        PERFORM UNTIL 1=2
            READ PROFILES-FILE
                AT END EXIT PERFORM
                NOT AT END
                    PERFORM VARYING IDX FROM 1 BY 1 UNTIL IDX > USER-COUNT
                        IF USERNAME(IDX) = PRO-USERNAME
                            MOVE PRO-USERNAME TO P-USERNAME(IDX)
                            MOVE PRO-FIRST-NAME TO P-FIRST-NAME(IDX)
                            MOVE PRO-LAST-NAME TO P-LAST-NAME(IDX)
                            MOVE PRO-UNIVERSITY TO P-UNIVERSITY(IDX)
                            MOVE PRO-GRAD-YEAR TO P-GRAD-YEAR(IDX)
                            MOVE PRO-ABOUT-ME TO P-ABOUT-ME(IDX)
                            MOVE PRO-MAJOR TO P-MAJOR(IDX)
                            MOVE PRO-EXPERIENCE TO P-EXPERIENCE(IDX)
                            MOVE PRO-EDUCATION TO P-EDUCATION(IDX)
                            EXIT PERFORM
                        END-IF
                    END-PERFORM
            END-READ
        END-PERFORM
        CLOSE PROFILES-FILE
    END-IF.

*> Save user accounts to the accounts file
SAVE-ACCOUNTS.
    OPEN OUTPUT ACCOUNTS-FILE
    MOVE 0 TO IDX
    PERFORM UNTIL IDX = USER-COUNT
        ADD 1 TO IDX
        MOVE USERNAME(IDX) TO ACC-USERNAME
        MOVE PASSWORD(IDX) TO ACC-PASSWORD
        WRITE ACC-REC
    END-PERFORM
    CLOSE ACCOUNTS-FILE.

*> Save user profiles to the profiles file
SAVE-PROFILES.
    OPEN OUTPUT PROFILES-FILE
    PERFORM VARYING IDX FROM 1 BY 1 UNTIL IDX > USER-COUNT
    *> Only write profiles for users that made those profiles
        IF P-USERNAME(IDX) NOT = SPACES
            MOVE P-USERNAME(IDX) TO PRO-USERNAME
            MOVE P-FIRST-NAME(IDX) TO PRO-FIRST-NAME
            MOVE P-LAST-NAME(IDX) TO PRO-LAST-NAME
            MOVE P-UNIVERSITY(IDX) TO PRO-UNIVERSITY
            MOVE P-GRAD-YEAR(IDX) TO PRO-GRAD-YEAR
            MOVE P-MAJOR(IDX) TO PRO-MAJOR
            MOVE P-ABOUT-ME(IDX) TO PRO-ABOUT-ME
            MOVE P-EXPERIENCE(IDX) TO PRO-EXPERIENCE
            MOVE P-EDUCATION(IDX) TO PRO-EDUCATION

            WRITE PRO-REC
        END-IF
    END-PERFORM
    CLOSE PROFILES-FILE.

USER-EXISTS.
    MOVE 'N' TO FOUND-NAME
    MOVE 0 TO IDX
    PERFORM UNTIL IDX = USER-COUNT OR FOUND-NAME = 'Y'
        ADD 1 TO IDX
        IF USERNAME(IDX) = WS-USERNAME
            MOVE 'Y' TO FOUND-NAME
        END-IF
    END-PERFORM.

CREATE-ACCOUNT.
    IF USER-COUNT >= 5
        MOVE "All permitted accounts have been created, please come back later" TO WS-LINE
        PERFORM WRITE-LN
        EXIT PARAGRAPH
    END-IF

    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE SPACES TO WS-LINE
        MOVE "Please enter a username: " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        MOVE WS-INPUT-LINE TO WS-USERNAME
        MOVE 'N' TO VALID-USERNAME
        IF WS-USERNAME = SPACES
            MOVE "Username cannot be empty." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            PERFORM USER-EXISTS
            IF FOUND-NAME = 'Y'
                MOVE "Username already exists. Please try again." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE 'Y' TO VALID-USERNAME
            END-IF
        END-IF
        IF VALID-USERNAME = 'Y'
            MOVE SPACES TO WS-LINE
            MOVE "Please enter a password: " TO WS-LINE
            PERFORM WRITE-LN
            PERFORM READ-NEXT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
                END-IF
            MOVE FUNCTION TRIM(WS-INPUT-LINE TRAILING) TO WS-PASSWORD
            PERFORM VALIDATE-PASSWORD
            IF HAS-DIGIT = 'Y' AND HAS-UPPERCASE = 'Y' AND HAS-SPECIAL = 'Y' AND PASSWORD-LENGTH >= 8 AND PASSWORD-LENGTH <= 12 AND HAS-SPACE = 'N'
                ADD 1 TO USER-COUNT
                MOVE WS-USERNAME TO USERNAME(USER-COUNT)
                MOVE WS-PASSWORD TO PASSWORD(USER-COUNT)
                MOVE "Account created successfully" TO WS-LINE
                PERFORM WRITE-LN
                EXIT PARAGRAPH
            ELSE
                MOVE "Password invalid. It must be 8-12 chars with no spaces at least one capital letter, one digit, and one special character." TO WS-LINE
                PERFORM WRITE-LN
                EXIT PARAGRAPH
            END-IF
        END-IF
    END-PERFORM.

LOGIN-USER.
    MOVE SPACES TO WS-LINE
    MOVE "Please enter your username: " TO WS-LINE
    PERFORM WRITE-LN
    PERFORM READ-NEXT
    IF EOF-INPUT = 'Y'
        EXIT PARAGRAPH
    END-IF
    MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-USERNAME
    MOVE SPACES TO WS-LINE
    MOVE "Please enter your password: " TO WS-LINE
    PERFORM WRITE-LN
    PERFORM READ-NEXT
    IF EOF-INPUT = 'Y'
        EXIT PARAGRAPH
    END-IF
    MOVE WS-INPUT-LINE TO WS-PASSWORD
    PERFORM USER-EXISTS
    IF FOUND-NAME = 'Y'
        MOVE 'N' TO FOUND-NAME
        MOVE 0 TO IDX
        PERFORM UNTIL IDX = USER-COUNT OR FOUND-NAME = 'Y'
            ADD 1 TO IDX
            IF USERNAME(IDX) = WS-USERNAME AND PASSWORD(IDX) = WS-PASSWORD
                MOVE 'Y' TO FOUND-NAME
            END-IF
        END-PERFORM
        IF FOUND-NAME = 'Y'
            STRING "You have successfully logged in. Welcome, " DELIMITED BY SIZE
                   FUNCTION TRIM(WS-USERNAME) DELIMITED BY SIZE
                   "!" DELIMITED BY SIZE
                   INTO WS-LINE
            PERFORM WRITE-LN
           *> Added to load user profile info after login for use in Send/View Requests
            MOVE WS-USERNAME TO PRO-USERNAME
            MOVE SPACES TO PRO-FIRST-NAME PRO-LAST-NAME
            PERFORM VARYING IDX FROM 1 BY 1 UNTIL IDX > USER-COUNT
               IF FUNCTION TRIM(P-USERNAME(IDX)) =
                  FUNCTION TRIM(PRO-USERNAME)
                   MOVE P-FIRST-NAME(IDX) TO PRO-FIRST-NAME
                   MOVE P-LAST-NAME(IDX) TO PRO-LAST-NAME
                   EXIT PERFORM
               END-IF
            END-PERFORM

            perform MAIN-PAGE

        ELSE
            MOVE "Incorrect password, please try again." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    ELSE
        MOVE "Incorrect Username, please try again." TO WS-LINE
        PERFORM WRITE-LN
    END-IF

    EXIT PARAGRAPH.


*> Validates password during registration
VALIDATE-PASSWORD.
    MOVE 'N' TO HAS-UPPERCASE HAS-DIGIT HAS-SPECIAL HAS-SPACE
    COMPUTE PASSWORD-LENGTH =
        FUNCTION LENGTH( FUNCTION TRIM(WS-PASSWORD TRAILING) )
    PERFORM VARYING I FROM 1 BY 1 UNTIL I > PASSWORD-LENGTH
       MOVE WS-PASSWORD(I:1) TO CHAR
       IF CHAR >= 'A' AND CHAR <= 'Z'
           MOVE 'Y' TO HAS-UPPERCASE
       ELSE IF CHAR >= '0' AND CHAR <= '9'
           MOVE 'Y' TO HAS-DIGIT
       ELSE IF CHAR NOT = SPACE AND
               NOT ((CHAR >= 'A' AND CHAR <= 'Z') OR
                    (CHAR >= 'a' AND CHAR <= 'z') OR
                    (CHAR >= '0' AND CHAR <= '9'))
        MOVE 'Y' TO HAS-SPECIAL
       ELSE IF CHAR = SPACE
        MOVE 'Y' TO HAS-SPACE
       END-IF
    END-PERFORM
    EXIT PARAGRAPH.

*> Main page that displays options after logging in
MAIN-PAGE.
    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE SPACES TO WS-LINE
        MOVE "You are on the main page" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "Select one of these options" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     1.Job search/internship" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     2.Find someone you know" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     3.Learn a new skill" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     4.Create/Edit My Profile" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     5.View My Profile" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     6.View Incoming Connection Requests" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     7.View Sent Connection Requests" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     8.View My Network" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     9.Messages" TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        MOVE WS-INPUT-LINE TO MAIN-CHOICE
        IF MAIN-CHOICE = "1"
            MOVE "You selected Job search/internship." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM SEARCH-JOB
        ELSE IF MAIN-CHOICE = "2"
            MOVE "You selected Find someone you know." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM FIND-HUMANS
        ELSE IF MAIN-CHOICE = "3"
            MOVE "You selected Learn a new skill." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM LEARN-SKILL
        ELSE IF MAIN-CHOICE = "4"
            MOVE "You selected Create/Edit My Profile." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM CREATE-PROFILE
        ELSE IF MAIN-CHOICE = "5"
            MOVE "You selected View My Profile." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM VIEW-PROFILE
        ELSE IF MAIN-CHOICE = "6"
            MOVE "You selected View Incoming Connection Requests" TO WS-LINE
            PERFORM WRITE-LN
            MOVE "INCOMING" TO WS-REQUEST-TYPE
            CALL "ViewRequests" USING PRO-FIRST-NAME PRO-LAST-NAME WS-REQUEST-TYPE EOF-INPUT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
        ELSE IF MAIN-CHOICE = "7"
            MOVE "You selected View Sent Connection Requests" TO WS-LINE
            MOVE "SENT" TO WS-REQUEST-TYPE
            CALL "ViewRequests" USING PRO-FIRST-NAME PRO-LAST-NAME WS-REQUEST-TYPE EOF-INPUT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
        ELSE IF MAIN-CHOICE = "8"
            MOVE "You selected View My Network." TO WS-LINE
            PERFORM WRITE-LN
            CALL "ViewNetwork" USING PRO-FIRST-NAME PRO-LAST-NAME
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
        ELSE IF MAIN-CHOICE = "9"
            MOVE "You selected Messages." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM MESSAGES-MENU
        ELSE
            MOVE "Invalid choice." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    END-PERFORM.

MESSAGES-MENU.
    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE SPACES TO WS-LINE
        MOVE "Select one of these options" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     1.Send a New Message" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     2.View My Messages" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     3.Return to Main Menu" TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        MOVE WS-INPUT-LINE TO MAIN-CHOICE
        IF MAIN-CHOICE = "1"
            MOVE "You selected Send a New Message." TO WS-LINE
            PERFORM WRITE-LN
            PERFORM SEND-MESSAGE
        ELSE IF MAIN-CHOICE = "2"
            MOVE "You selected View My Messages." TO WS-LINE
            PERFORM WRITE-LN
            CALL "ViewMessages" USING WS-USERNAME
        ELSE IF MAIN-CHOICE = "3"
            EXIT PERFORM
        ELSE
            MOVE "Invalid choice." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    END-PERFORM.

SEND-MESSAGE.
    MOVE SPACES TO WS-LINE
    MOVE "--- Send a New Message ---" TO WS-LINE
    PERFORM WRITE-LN

    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE SPACES TO WS-LINE
        MOVE "Enter the username of the recipient: " TO WS-LINE
        PERFORM WRITE-LN

        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF

        MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-FULL-NAME

        IF WS-FULL-NAME = SPACES
            MOVE "Username cannot be empty." TO WS-LINE
            PERFORM WRITE-LN
            CONTINUE
        ELSE
            *> Check if trying to message yourself
            IF FUNCTION UPPER-CASE(FUNCTION TRIM(WS-FULL-NAME)) =
               FUNCTION UPPER-CASE(FUNCTION TRIM(WS-USERNAME))
                MOVE "You cannot send a message to yourself." TO WS-LINE
                PERFORM WRITE-LN
                CONTINUE
            ELSE
                *> Call SendMessage module to validate recipient
                MOVE "N" TO WS-FOUND-USER
                CALL "SendMessage" USING WS-USERNAME PRO-FIRST-NAME PRO-LAST-NAME
                                         WS-FULL-NAME WS-FOUND-USER

                *> If validation passed, proceed to get message content
                IF WS-FOUND-USER = "Y"
                    *> Loop until valid message is entered
                    MOVE 'N' TO WS-VALID-INPUT
                    PERFORM UNTIL WS-VALID-INPUT = 'Y' OR EOF-INPUT = 'Y'
                        *> Get message content
                        MOVE SPACES TO WS-LINE
                        MOVE "Enter your message (max 200 characters): " TO WS-LINE
                        PERFORM WRITE-LN

                        PERFORM READ-NEXT
                        IF EOF-INPUT = 'Y'
                            EXIT PERFORM
                        END-IF

                        *> Validate length BEFORE trimming/moving to smaller variable
                        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
                            MOVE "Message cannot be empty." TO WS-LINE
                            PERFORM WRITE-LN
                        ELSE
                            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 200
                                MOVE "Invalid message, must be 200 characters or less." TO WS-LINE
                                PERFORM WRITE-LN
                            ELSE
                                *> Move to proper 200-char variable after validation passes
                                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-MESSAGE-CONTENT
                                *> Save the message
                                PERFORM SAVE-MESSAGE
                                MOVE SPACES TO WS-LINE
                                STRING "Message sent to " DELIMITED BY SIZE
                                       FUNCTION TRIM(WS-FULL-NAME) DELIMITED BY SIZE
                                       " successfully!" DELIMITED BY SIZE
                                       INTO WS-LINE
                                PERFORM WRITE-LN
                                MOVE 'Y' TO WS-VALID-INPUT
                            END-IF
                        END-IF
                    END-PERFORM
                    EXIT PERFORM
                END-IF
            END-IF
        END-IF
    END-PERFORM

    EXIT PARAGRAPH.

SAVE-MESSAGE.
    *> Get current date and time
    ACCEPT WS-CURRENT-DATE FROM DATE YYYYMMDD
    ACCEPT WS-CURRENT-TIME FROM TIME

    *> Format timestamp as "YYYY-MM-DD HH:MM:SS"
    STRING WS-YEAR DELIMITED BY SIZE
           "-" DELIMITED BY SIZE
           WS-MONTH DELIMITED BY SIZE
           "-" DELIMITED BY SIZE
           WS-DAY DELIMITED BY SIZE
           " " DELIMITED BY SIZE
           WS-HOUR DELIMITED BY SIZE
           ":" DELIMITED BY SIZE
           WS-MINUTE DELIMITED BY SIZE
           ":" DELIMITED BY SIZE
           WS-SECOND DELIMITED BY SIZE
           INTO WS-TIMESTAMP
    END-STRING

    *> Open messages file in extend mode to append new message
    OPEN EXTEND MESSAGES-FILE

    IF MESSAGES-STAT NOT = "00" AND MESSAGES-STAT NOT = "35"
        MOVE "Error saving message." TO WS-LINE
        PERFORM WRITE-LN
        CLOSE MESSAGES-FILE
        EXIT PARAGRAPH
    END-IF

    *> If file doesn't exist (status 35), close and open as output
    IF MESSAGES-STAT = "35"
        CLOSE MESSAGES-FILE
        OPEN OUTPUT MESSAGES-FILE
    END-IF

    *> Populate message record
    MOVE WS-USERNAME TO MSG-SENDER
    MOVE WS-FULL-NAME TO MSG-RECIPIENT
    MOVE WS-MESSAGE-CONTENT TO MSG-MESSAGE
    MOVE WS-TIMESTAMP TO MSG-TIMESTAMP
    MOVE "UNREAD" TO MSG-STATUS

    *> Write the message record
    WRITE MESSAGES-REC

    CLOSE MESSAGES-FILE
    EXIT PARAGRAPH.

*> Deals with user selecting "Job search/internship"
SEARCH-JOB.
    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE SPACES TO WS-LINE
        MOVE "--- Job Search/Internship ---" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "1. Post a Job/Internship" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "2. Browse Jobs/Internships" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "3. View My Applications" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "4. Return to Main Menu" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "Enter your choice: " TO WS-LINE
        PERFORM WRITE-LN

        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF

        MOVE WS-INPUT-LINE TO MAIN-CHOICE

        IF MAIN-CHOICE = "1"
            MOVE "You selected Post a Job/Internship." TO WS-LINE
            PERFORM WRITE-LN
            CALL "Jobs" USING WS-USERNAME EOF-INPUT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
        ELSE IF MAIN-CHOICE = "2"
            MOVE "You selected Browse Jobs/Internships." TO WS-LINE
            PERFORM WRITE-LN
            CALL "BrowseJobs" USING WS-USERNAME EOF-INPUT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
        ELSE IF MAIN-CHOICE = "3"
            MOVE "You selected View My Applications." TO WS-LINE
            PERFORM WRITE-LN
            MOVE 'Y' TO WS-VALID-INPUT
            CALL "ViewApplications" USING WS-USERNAME WS-VALID-INPUT EOF-INPUT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
        ELSE IF MAIN-CHOICE = "4"
            MOVE "Returning to Main Menu." TO WS-LINE
            PERFORM WRITE-LN
            EXIT PERFORM
        ELSE
            MOVE "Invalid choice." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    END-PERFORM
    EXIT PARAGRAPH.
*> Deals with user selecting "Find someone you know"
FIND-HUMANS.
    MOVE SPACES TO WS-LINE
    MOVE "--- Find Someone You Know ---" TO WS-LINE
    PERFORM WRITE-LN

    MOVE SPACES TO WS-LINE
    MOVE "Enter the full name of the person you are looking for: " TO WS-LINE
    PERFORM WRITE-LN

    PERFORM READ-NEXT
    IF EOF-INPUT = 'Y'
       EXIT PARAGRAPH
    END-IF

    MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-SEARCH-NAME

    IF WS-SEARCH-NAME = SPACES
       MOVE "Search name cannot be empty." TO WS-LINE
       PERFORM WRITE-LN
       EXIT PARAGRAPH
    END-IF

    *> Search through all profiles for matching full name
    PERFORM SEARCH-USER-BY-NAME

    IF WS-FOUND-USER = 'Y'
       PERFORM DISPLAY-FOUND-PROFILE

       MOVE 0 TO WS-FINDCHOICE

       MOVE SPACES TO WS-LINE
       MOVE "-------------------------" TO WS-LINE
       PERFORM WRITE-LN
       MOVE "1. Send Connection Request" TO WS-LINE
       PERFORM WRITE-LN
       MOVE "2. Return to Main Menu" TO WS-LINE
       PERFORM WRITE-LN
       MOVE "Enter your choice: " TO WS-LINE
       PERFORM WRITE-LN

       PERFORM READ-NEXT
       IF EOF-INPUT = 'Y'
          EXIT PARAGRAPH
       END-IF

       MOVE WS-INPUT-LINE TO WS-FINDCHOICE

       IF WS-FINDCHOICE = "1"
           CALL "SendRequest" USING PRO-FIRST-NAME PRO-LAST-NAME WS-FIRST-NAME WS-LAST-NAME
       ELSE IF WS-FINDCHOICE = "2"
           EXIT PARAGRAPH
       ELSE
           MOVE "Invalid choice. Returning to Main Menu." TO WS-LINE
           PERFORM WRITE-LN
       END-IF
    ELSE
       MOVE SPACES TO WS-LINE
       STRING "No one by that name could be found." INTO WS-LINE
       PERFORM WRITE-LN
    END-IF

    EXIT PARAGRAPH.

*> Function to search for a user by their full name
SEARCH-USER-BY-NAME.
    MOVE 'N' TO WS-FOUND-USER
    MOVE 0 TO WS-FOUND-IDX

    *> Parse the search input to extract first and last names
    PERFORM PARSE-SEARCH-INPUT

    PERFORM VARYING IDX FROM 1 BY 1 UNTIL IDX > USER-COUNT OR WS-FOUND-USER = 'Y'
        *> Only search profiles that exist
        IF P-USERNAME(IDX) NOT = SPACES
            *> Compare first name and last name separately (case-insensitive)
            IF FUNCTION UPPER-CASE(FUNCTION TRIM(P-FIRST-NAME(IDX))) =
               FUNCTION UPPER-CASE(FUNCTION TRIM(WS-FIRST-NAME)) AND
               FUNCTION UPPER-CASE(FUNCTION TRIM(P-LAST-NAME(IDX))) =
               FUNCTION UPPER-CASE(FUNCTION TRIM(WS-LAST-NAME))
                MOVE 'Y' TO WS-FOUND-USER
                MOVE IDX TO WS-FOUND-IDX
            END-IF
        END-IF
    END-PERFORM

    EXIT PARAGRAPH.

*> New paragraph to parse search input into first and last names
PARSE-SEARCH-INPUT.
    MOVE SPACES TO WS-FIRST-NAME WS-LAST-NAME
    MOVE 'N' TO HAS-SPACE
    MOVE 1 TO PASSWORD-LENGTH *> Reuse as position counter

    *> Find the first space to separate first and last names
    PERFORM VARYING I FROM 1 BY 1 UNTIL I > FUNCTION LENGTH(FUNCTION TRIM(WS-SEARCH-NAME)) OR HAS-SPACE = 'Y'
        MOVE WS-SEARCH-NAME(I:1) TO CHAR
        IF CHAR = SPACE OR CHAR = LOW-VALUE
            MOVE 'Y' TO HAS-SPACE
            MOVE I TO PASSWORD-LENGTH
        END-IF
    END-PERFORM

    *> Extract first name (everything before the first space)
    IF HAS-SPACE = 'Y'
        MOVE WS-SEARCH-NAME(1:PASSWORD-LENGTH - 1) TO WS-FIRST-NAME
        *> Extract last name (everything after the first space, trimmed)
        MOVE FUNCTION TRIM(WS-SEARCH-NAME(PASSWORD-LENGTH + 1:)) TO WS-LAST-NAME
    ELSE
        *> If no space found, treat entire input as first name
        MOVE FUNCTION TRIM(WS-SEARCH-NAME) TO WS-FIRST-NAME
    END-IF

    EXIT PARAGRAPH.

*> Function to display the found users profile
DISPLAY-FOUND-PROFILE.
     MOVE SPACES TO WS-LINE
     MOVE "--- Profile Found ---" TO WS-LINE
     PERFORM WRITE-LN

     MOVE SPACES TO WS-LINE
     STRING "Name: " DELIMITED BY SIZE
       FUNCTION TRIM(P-FIRST-NAME(WS-FOUND-IDX)) DELIMITED BY SIZE
       " " DELIMITED BY SIZE
       FUNCTION TRIM(P-LAST-NAME(WS-FOUND-IDX)) DELIMITED BY SIZE
       INTO WS-LINE
     PERFORM WRITE-LN

     MOVE SPACES TO WS-LINE
     STRING "University: " DELIMITED BY SIZE
       FUNCTION TRIM(P-UNIVERSITY(WS-FOUND-IDX)) DELIMITED BY SIZE
       INTO WS-LINE
     PERFORM WRITE-LN

     MOVE SPACES TO WS-LINE
     STRING "Graduation Year: " DELIMITED BY SIZE
       P-GRAD-YEAR(WS-FOUND-IDX) DELIMITED BY SIZE
       INTO WS-LINE
     PERFORM WRITE-LN

     MOVE SPACES TO WS-LINE
     STRING "Major: " DELIMITED BY SIZE
       FUNCTION TRIM(P-MAJOR(WS-FOUND-IDX)) DELIMITED BY SIZE
       INTO WS-LINE
     PERFORM WRITE-LN

     MOVE SPACES TO WS-LINE
     IF P-ABOUT-ME(WS-FOUND-IDX) NOT = spaces
       STRING "About Me: " DELIMITED BY SIZE
           FUNCTION TRIM(P-ABOUT-ME(WS-FOUND-IDX)) DELIMITED BY SIZE
           INTO WS-LINE
       PERFORM WRITE-LN
     ELSE
       MOVE "About Me: N/A" TO WS-LINE
       PERFORM WRITE-LN
     END-IF

     MOVE 1 TO I
     PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3
       MOVE I TO I-DISPLAY
       IF P-JOB-TITLE(WS-FOUND-IDX, I) NOT = SPACES
           MOVE SPACES TO WS-LINE
           STRING "Experience #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN

           MOVE SPACES TO WS-LINE
           STRING "  Job Title: " DELIMITED BY SIZE
               FUNCTION TRIM(P-JOB-TITLE(WS-FOUND-IDX, I)) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN

           MOVE SPACES TO WS-LINE
           STRING " Company: " DELIMITED BY SIZE
               FUNCTION TRIM(P-JOB-COMPANY(WS-FOUND-IDX, I)) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN

           MOVE SPACES TO WS-LINE
           STRING "  Dates: " DELIMITED BY SIZE
               FUNCTION TRIM(P-JOB-DURATION(WS-FOUND-IDX, I)) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN

           MOVE SPACES TO WS-LINE
           STRING "  Description: " DELIMITED BY SIZE
               FUNCTION TRIM(P-JOB-DESCRIPTION(WS-FOUND-IDX, I)) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN
       ELSE
           MOVE SPACES TO WS-LINE
           STRING "Experience #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               ": N/A" DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN
       END-IF
     END-PERFORM

     MOVE 1 TO I
     PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3
       MOVE I TO I-DISPLAY
       IF P-DEGREE-TITLE(WS-FOUND-IDX, I) NOT = SPACES
           MOVE SPACES TO WS-LINE
           STRING "Degree #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN

           MOVE SPACES TO WS-LINE
           STRING "  Degree: " DELIMITED BY SIZE
               FUNCTION TRIM(P-DEGREE-TITLE(WS-FOUND-IDX, I)) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN

           MOVE SPACES TO WS-LINE
           STRING "  University: " DELIMITED BY SIZE
               FUNCTION TRIM(P-DEGREE-SCHOOL(WS-FOUND-IDX, I)) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN

           MOVE SPACES TO WS-LINE
           STRING "  Years: " DELIMITED BY SIZE
               FUNCTION TRIM(P-DEGREE-YEARS(WS-FOUND-IDX, I)) DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN
       ELSE
           MOVE SPACES TO WS-LINE
           STRING "Degree #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               ": N/A" DELIMITED BY SIZE
               INTO WS-LINE
           PERFORM WRITE-LN
       END-IF
     END-PERFORM

     EXIT PARAGRAPH.

*> Profile creation functions
*> Function to capture the first name during profile creation/editing
FIRST-NAME-TAKING.
    MOVE SPACES TO WS-FIRST-NAME
    PERFORM UNTIL WS-FIRST-NAME NOT = SPACES OR EOF-INPUT = 'Y'
        MOVE "Enter First Name: " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "First Name is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 40
                MOVE "First Name cannot be longer than 40 characters." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-FIRST-NAME
            END-IF
        END-IF
    END-PERFORM.

*> Function to capture the major during profile creation/editing
MAJOR-TAKING.
MOVE SPACES TO WS-MAJOR
    PERFORM UNTIL WS-MAJOR NOT = SPACES OR EOF-INPUT = 'Y'
        MOVE "Enter Major: " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "Major is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 60
                MOVE "Major cannot be longer than 60 characters." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-MAJOR
            END-IF
        END-IF
    END-PERFORM.


*> Function to capture the last name during profile creation/editing
LAST-NAME-TAKING.
    MOVE SPACES TO WS-LAST-NAME
    PERFORM UNTIL WS-LAST-NAME NOT = SPACES OR EOF-INPUT = 'Y'
        MOVE "Enter Last Name: " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "Last Name is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 40
                MOVE "Last Name cannot be longer than 40 characters." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-LAST-NAME
            END-IF
        END-IF
    END-PERFORM.

*> Function to capture the optional bio during profile creation/editing
ABOUT-ME-TAKING.
    MOVE 'N' TO WS-VALID-INPUT
    MOVE SPACES TO WS-ABOUT-ME
    PERFORM UNTIL WS-VALID-INPUT = 'Y' OR WS-INPUT-LINE = SPACES
        MOVE "Enter About Me (optional, max 200 chars, enter blank line to skip):" TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF

        IF WS-INPUT-LINE NOT = SPACES
           IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 200
               MOVE "About Me cannot be longer than 200 characters." TO WS-LINE
               MOVE 'N' TO WS-VALID-INPUT
               PERFORM WRITE-LN
           ELSE
               MOVE WS-INPUT-LINE TO WS-ABOUT-ME
               MOVE 'Y' TO WS-VALID-INPUT
           END-IF
        ELSE
           MOVE 'Y' TO WS-VALID-INPUT
        END-IF
    END-PERFORM.
EXIT PARAGRAPH.

*> Function to capture the university during profile creation/editing
UNIVERSITY-TAKING.
MOVE SPACES TO WS-UNIVERSITY
    PERFORM UNTIL WS-UNIVERSITY NOT = SPACES OR EOF-INPUT = 'Y'
        MOVE "Enter University/College Attended: " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "University/College is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 60
                MOVE "University/College cannot be longer than 60 characters." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-UNIVERSITY
            END-IF
        END-IF
    END-PERFORM.

*> Function to capture the graduation year during profile creation/editing
GRAD-YEAR-TAKING.
MOVE 0 TO WS-GRAD-YEAR.
    PERFORM UNTIL WS-GRAD-YEAR > 0 OR EOF-INPUT = 'Y'
        MOVE "Enter Graduation Year (YYYY):" TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "Graduation Year is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
            MOVE 0 TO WS-GRAD-YEAR
        ELSE
           IF FUNCTION TEST-NUMVAL(FUNCTION TRIM(WS-INPUT-LINE)) = 0 AND
              FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) = 4
               MOVE FUNCTION NUMVAL(FUNCTION TRIM(WS-INPUT-LINE)) TO WS-GRAD-YEAR
               IF WS-GRAD-YEAR >= 2025 AND WS-GRAD-YEAR <= 2033
                   EXIT PERFORM
               ELSE
                   MOVE "Graduation Year has to be between 2025 and 2033." TO WS-LINE
                   PERFORM WRITE-LN
                   MOVE 0 TO WS-GRAD-YEAR
               END-IF
           ELSE
               MOVE "Graduation Year has to follow a 4 digit format (e.g., 2025)." TO WS-LINE
               PERFORM WRITE-LN
               MOVE 0 TO WS-GRAD-YEAR
           END-IF
        END-IF
    END-PERFORM.

*> Function to capture the experience details during profile creation/editing
EXPERIENCE-TAKING.
        MOVE 1 TO I
        MOVE SPACES TO WS-JOB-TITLE(1) WS-JOB-COMPANY(1) WS-JOB-DESCRIPTION(1) WS-JOB-DURATION(1)
        MOVE SPACES TO WS-JOB-TITLE(2) WS-JOB-COMPANY(2) WS-JOB-DESCRIPTION(2) WS-JOB-DURATION(2)
        MOVE SPACES TO WS-JOB-TITLE(3) WS-JOB-COMPANY(3) WS-JOB-DESCRIPTION(3) WS-JOB-DURATION(3)
        PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3 OR EOF-INPUT = 'Y'
            *> MOVE SPACES TO WS-JOB-TITLE(I) WS-JOB-COMPANY(I) WS-JOB-DESCRIPTION(I) WS-JOB-DURATION(I)
            MOVE I TO I-DISPLAY
            MOVE "Add Experience (optional, max 3 entries. Enter 'DONE' to finish):" TO WS-LINE
            PERFORM WRITE-LN
            PERFORM READ-NEXT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
            IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES OR FUNCTION UPPER-CASE(FUNCTION TRIM(WS-INPUT-LINE)) = "DONE"
                IF FUNCTION UPPER-CASE(FUNCTION TRIM(WS-INPUT-LINE)) = "DONE"
                    EXIT PERFORM
                END-IF
                CONTINUE
            END-IF
            PERFORM UNTIL WS-JOB-TITLE(I) NOT = SPACES OR EOF-INPUT = 'Y'
               MOVE SPACES TO WS-LINE
               STRING "Experience #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               " - Title:" DELIMITED BY SIZE
               INTO WS-LINE
               PERFORM WRITE-LN
               PERFORM READ-NEXT
               IF EOF-INPUT = 'Y'
                   EXIT PERFORM
               END-IF
               IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
                   MOVE "Title is required. Please enter it." TO WS-LINE
                   PERFORM WRITE-LN
               ELSE
                   IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 40
                       MOVE "Title cannot be longer than 40 characters." TO WS-LINE
                       PERFORM WRITE-LN
                       ELSE
                          MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-TITLE(I)
                       END-IF
               END-IF
            END-PERFORM
            PERFORM UNTIL WS-JOB-COMPANY(I) NOT = SPACES OR EOF-INPUT = 'Y'
               MOVE SPACES TO WS-LINE
               STRING "Experience #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               " - Company/Organization:" DELIMITED BY SIZE
               INTO WS-LINE
               PERFORM WRITE-LN
               PERFORM READ-NEXT
               IF EOF-INPUT = 'Y'
                   EXIT PERFORM
               END-IF
               IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
                   MOVE "Company is required. Please enter it." TO WS-LINE
                   PERFORM WRITE-LN
               ELSE
                   IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 40
                       MOVE "Company cannot be longer than 40 characters." TO WS-LINE
                       PERFORM WRITE-LN
                   ELSE
                        MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-COMPANY(I)
                   END-IF
               END-IF
            END-PERFORM
            PERFORM UNTIL WS-JOB-DURATION(I) NOT = SPACES OR EOF-INPUT = 'Y'
               MOVE SPACES TO WS-LINE
               STRING "Experience #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               " - Dates (e.g., 05/25-09/25):" DELIMITED BY SIZE
               INTO WS-LINE
               PERFORM WRITE-LN
               PERFORM READ-NEXT
               IF EOF-INPUT = 'Y'
                   EXIT PERFORM
               END-IF
               IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
                   MOVE "Dates are required. Please enter them." TO WS-LINE
                   PERFORM WRITE-LN
               ELSE
                   IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) NOT = 11 OR
                      FUNCTION TEST-NUMVAL(WS-INPUT-LINE(1:2)) NOT = 0 OR
                      FUNCTION TEST-NUMVAL(WS-INPUT-LINE(4:2)) NOT = 0 OR
                      FUNCTION TEST-NUMVAL(WS-INPUT-LINE(7:2)) NOT = 0 OR
                      FUNCTION TEST-NUMVAL(WS-INPUT-LINE(10:2)) NOT = 0 OR
                      WS-INPUT-LINE(3:1) NOT = "/" OR
                      WS-INPUT-LINE(6:1) NOT = "-" OR
                      WS-INPUT-LINE(9:1) NOT = "/"
                       MOVE "Invalid date format. Please use MM/YY-MM/YY." TO WS-LINE
                       PERFORM WRITE-LN
                   ELSE
                       *> Проверка что первая дата < второй даты
                       IF (FUNCTION NUMVAL(WS-INPUT-LINE(4:2)) < FUNCTION NUMVAL(WS-INPUT-LINE(10:2))) OR
                          (FUNCTION NUMVAL(WS-INPUT-LINE(4:2)) = FUNCTION NUMVAL(WS-INPUT-LINE(10:2)) AND
                           FUNCTION NUMVAL(WS-INPUT-LINE(1:2)) < FUNCTION NUMVAL(WS-INPUT-LINE(7:2)))
                           MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-DURATION(I)
                       ELSE
                           MOVE "End date must be after start date (MM/YY-MM/YY)." TO WS-LINE
                           PERFORM WRITE-LN
                       END-IF
                   END-IF
               END-IF
            END-PERFORM
            MOVE SPACES TO WS-LINE
            MOVE 'N' TO WS-VALID-INPUT
            PERFORM UNTIL WS-VALID-INPUT = 'Y' OR WS-INPUT-LINE = SPACES
               STRING "Experience #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               " - Description (optional, max 200 chars, blank to skip):" DELIMITED BY SIZE
               INTO WS-LINE
               PERFORM WRITE-LN
               PERFORM READ-NEXT
               IF EOF-INPUT = 'Y'
                   EXIT PERFORM
               END-IF
               IF WS-INPUT-LINE NOT = SPACES
                   IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 200
                       MOVE "Description cannot be longer than 200 characters." TO WS-LINE
                       MOVE 'N' TO WS-VALID-INPUT
                       PERFORM WRITE-LN
                   ELSE
                       MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-DESCRIPTION(I)
                       MOVE 'Y' TO WS-VALID-INPUT
                   END-IF
               ELSE
                   MOVE 'Y' TO WS-VALID-INPUT
               END-IF
            END-PERFORM
       END-PERFORM.
*> Function to capture the education details during profile creation/editing
EDUCATION-TAKING.
        MOVE 1 TO I
        MOVE SPACES TO WS-DEGREE-TITLE(1) WS-DEGREE-SCHOOL(1) WS-DEGREE-YEARS(1)
        MOVE SPACES TO WS-DEGREE-TITLE(2) WS-DEGREE-SCHOOL(2) WS-DEGREE-YEARS(2)
        MOVE SPACES TO WS-DEGREE-TITLE(3) WS-DEGREE-SCHOOL(3) WS-DEGREE-YEARS(3)

        PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3 OR EOF-INPUT = 'Y'
            *> MOVE SPACES TO WS-DEGREE-TITLE(I) WS-DEGREE-SCHOOL(I) WS-DEGREE-YEARS(I)
            MOVE I TO I-DISPLAY
            MOVE "Add Education (optional, max 3 entries. Enter 'DONE' to finish):" TO WS-LINE
            PERFORM WRITE-LN
            PERFORM READ-NEXT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
            IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES OR FUNCTION UPPER-CASE(FUNCTION TRIM(WS-INPUT-LINE)) = "DONE"
                IF FUNCTION UPPER-CASE(FUNCTION TRIM(WS-INPUT-LINE)) = "DONE"
                    EXIT PERFORM
                END-IF
                CONTINUE
            END-IF
            PERFORM UNTIL WS-DEGREE-TITLE(I) NOT = SPACES OR EOF-INPUT = 'Y'
               MOVE SPACES TO WS-LINE
               STRING "Education #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               " - Degree:" DELIMITED BY SIZE
               INTO WS-LINE
               PERFORM WRITE-LN
               PERFORM READ-NEXT
               IF EOF-INPUT = 'Y'
                   EXIT PERFORM
               END-IF
               IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
                   MOVE "Degree is required. Please enter it." TO WS-LINE
                   PERFORM WRITE-LN
               ELSE
                   IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 40
                       MOVE "Degree cannot be longer than 40 characters." TO WS-LINE
                       PERFORM WRITE-LN
                       ELSE
                          MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-DEGREE-TITLE(I)
                       END-IF
               END-IF
            END-PERFORM
            PERFORM UNTIL WS-DEGREE-SCHOOL(I) NOT = SPACES OR EOF-INPUT = 'Y'
               MOVE SPACES TO WS-LINE
               STRING "Education #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               " - University/College:" DELIMITED BY SIZE
               INTO WS-LINE
               PERFORM WRITE-LN
               PERFORM READ-NEXT
               IF EOF-INPUT = 'Y'
                   EXIT PERFORM
               END-IF
               IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
                   MOVE "University is required. Please enter it." TO WS-LINE
                   PERFORM WRITE-LN
               ELSE
                   IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 40
                       MOVE "University cannot be longer than 40 characters." TO WS-LINE
                       PERFORM WRITE-LN
                       ELSE
                          MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-DEGREE-SCHOOL(I)
                       END-IF
               END-IF
            END-PERFORM
            PERFORM UNTIL WS-DEGREE-YEARS(I) NOT = SPACES OR EOF-INPUT = 'Y'
               MOVE SPACES TO WS-LINE
               STRING "Education #" DELIMITED BY SIZE
               FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
               " - Years Attended (e.g., 2023-2025):" DELIMITED BY SIZE
               INTO WS-LINE
               PERFORM WRITE-LN
               PERFORM READ-NEXT
               IF EOF-INPUT = 'Y'
                   EXIT PERFORM
               END-IF
               IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
                   MOVE "Years Attended are required. Please enter them." TO WS-LINE
                   PERFORM WRITE-LN
               ELSE
                   IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) NOT = 9
                      OR WS-INPUT-LINE(5:1) NOT = "-"
                      OR FUNCTION TEST-NUMVAL(WS-INPUT-LINE(1:4)) NOT = 0
                      OR FUNCTION TEST-NUMVAL(WS-INPUT-LINE(6:4)) NOT = 0
                      MOVE "Years Attended must be in format YYYY-YYYY (digits only)." TO WS-LINE
                      PERFORM WRITE-LN
                   ELSE
                       IF (FUNCTION NUMVAL(WS-INPUT-LINE(1:4)) < FUNCTION NUMVAL(WS-INPUT-LINE(6:4)))
                           MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-DEGREE-YEARS(I)
                       ELSE
                           MOVE "End date must be after start date (MM/YY-MM/YY)." TO WS-LINE
                           PERFORM WRITE-LN
                       END-IF
                   END-IF
               END-IF
            END-PERFORM
        END-PERFORM.

*> Main function to create or edit a profile
CREATE-PROFILE.
    *> Write the message to identify that we started making a profile
    MOVE "--- Create/Edit Profile ---" TO WS-LINE
    PERFORM WRITE-LN
    *> save the old name to check if the user changed it later
    STRING FUNCTION TRIM(P-FIRST-NAME(IDX)) DELIMITED BY SIZE
           " " DELIMITED BY SIZE
           FUNCTION TRIM(P-LAST-NAME(IDX)) DELIMITED BY SIZE
           INTO WS-OLD-NAME
     END-STRING

    *> Get Required profile fields
    perform FIRST-NAME-TAKING
    IF EOF-INPUT = 'Y'
        MOVE "Profile creation stopped because required field First Name was not provided." TO WS-LINE
        PERFORM WRITE-LN
        EXIT PARAGRAPH
    END-IF.

    perform LAST-NAME-TAKING
    IF EOF-INPUT = 'Y'
        MOVE "Profile creation stopped because required field Last Name was not provided." TO WS-LINE
        PERFORM WRITE-LN
        EXIT PARAGRAPH
    END-IF.

    perform UNIVERSITY-TAKING
    IF EOF-INPUT = 'Y'
        MOVE "Profile creation stopped because required field University was not provided." TO WS-LINE
        PERFORM WRITE-LN
        EXIT PARAGRAPH
    END-IF.

    perform GRAD-YEAR-TAKING
    IF EOF-INPUT = 'Y'
        MOVE "Profile creation stopped because required field Graduation Year was not provided." TO WS-LINE
        PERFORM WRITE-LN
        EXIT PARAGRAPH
    END-IF.

    perform MAJOR-TAKING
    IF EOF-INPUT = 'Y'
        MOVE "Profile creation stopped because required field Major was not provided." TO WS-LINE
        PERFORM WRITE-LN
        EXIT PARAGRAPH
    END-IF.

    *> Get Optional profile fields
    perform ABOUT-ME-TAKING

    perform EXPERIENCE-TAKING

    perform EDUCATION-TAKING

    *> Save the profile information to the table using the current user's index
    MOVE WS-USERNAME TO P-USERNAME(IDX)
    MOVE WS-FIRST-NAME TO P-FIRST-NAME(IDX)
    MOVE WS-LAST-NAME TO P-LAST-NAME(IDX)
    MOVE WS-UNIVERSITY TO P-UNIVERSITY(IDX)
    MOVE WS-GRAD-YEAR TO P-GRAD-YEAR(IDX)
    MOVE WS-MAJOR TO P-MAJOR(IDX)
    MOVE WS-ABOUT-ME TO P-ABOUT-ME(IDX)
    MOVE WS-EXPERIENCE TO P-EXPERIENCE(IDX)
    MOVE WS-EDUCATION TO P-EDUCATION(IDX)

    *>Build full name for the new name
    STRING FUNCTION TRIM(WS-FIRST-NAME) DELIMITED BY SIZE
           " " DELIMITED BY SIZE
           FUNCTION TRIM(WS-LAST-NAME) DELIMITED BY SIZE
           INTO WS-NEW-NAME
    END-STRING

    IF FUNCTION TRIM(WS-OLD-NAME) NOT = FUNCTION TRIM(WS-NEW-NAME)
       OPEN INPUT CONNECTIONS-FILE
       OPEN OUTPUT TEMP-CONNECTIONS-FILE

       MOVE "N" TO EOF-CONN
       PERFORM UNTIL EOF-CONN = "Y"
           READ CONNECTIONS-FILE
               AT END
                   MOVE 'Y' TO EOF-CONN
               NOT AT END
                   IF FUNCTION TRIM(SENDER-NAME) = FUNCTION TRIM(WS-OLD-NAME)
                       MOVE FUNCTION TRIM(WS-NEW-NAME) TO SENDER-NAME
                   ELSE
                       IF FUNCTION TRIM(RECIPIENT-NAME) = FUNCTION TRIM(WS-OLD-NAME)
                           MOVE FUNCTION TRIM(WS-NEW-NAME) TO RECIPIENT-NAME
                       END-IF
                   END-IF

                   MOVE SENDER-NAME TO TEMP-SENDER-NAME
                   MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                   MOVE REQ-STATUS TO TEMP-REQ-STATUS
                   WRITE TEMP-REC
           END-READ
       END-PERFORM
       CLOSE CONNECTIONS-FILE
       CLOSE TEMP-CONNECTIONS-FILE

       CALL "SYSTEM" USING
           BY CONTENT "mv src/InCollege-Temp-Connections.txt src/InCollege-Connections.txt"
    END-IF

    MOVE "Profile saved successfully!" TO WS-LINE
    PERFORM WRITE-LN.
    EXIT PARAGRAPH.

*> Main function to view your own profile
VIEW-PROFILE.
    IF P-USERNAME(IDX) = SPACES
        MOVE "No profile has been found associated with this username." TO WS-LINE
        PERFORM WRITE-LN
    ELSE
        MOVE "--- Your Profile ---" TO WS-LINE
        PERFORM WRITE-LN
        MOVE SPACES TO WS-LINE
        STRING "Name: " DELIMITED BY SIZE
               FUNCTION TRIM(P-FIRST-NAME(IDX)) DELIMITED BY SIZE
               " " DELIMITED BY SIZE
               FUNCTION TRIM(P-LAST-NAME(IDX)) DELIMITED BY SIZE
               INTO WS-LINE
        PERFORM WRITE-LN
        MOVE SPACES TO WS-LINE
        STRING "University: " DELIMITED BY SIZE
               FUNCTION TRIM(P-UNIVERSITY(IDX)) DELIMITED BY SIZE
               INTO WS-LINE
        PERFORM WRITE-LN
        MOVE SPACES TO WS-LINE
        STRING "Graduation Year: " DELIMITED BY SIZE
               P-GRAD-YEAR(IDX) DELIMITED BY SIZE
               INTO WS-LINE
        PERFORM WRITE-LN
        MOVE SPACES TO WS-LINE
        STRING "Major: " DELIMITED BY SIZE
               FUNCTION TRIM(P-MAJOR(IDX)) DELIMITED BY SIZE
               INTO WS-LINE
        PERFORM WRITE-LN
        MOVE SPACES TO WS-LINE
        IF P-ABOUT-ME(IDX) NOT = SPACES
            STRING "About Me: " DELIMITED BY SIZE
                   FUNCTION TRIM(P-ABOUT-ME(IDX)) DELIMITED BY SIZE
                   INTO WS-LINE
            PERFORM WRITE-LN
        ELSE
            MOVE "About Me: N/A" TO WS-LINE
            PERFORM WRITE-LN
        END-IF

        *> Display Experiences entries
        MOVE 1 TO I
        PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3
            MOVE I TO I-DISPLAY
            IF P-JOB-TITLE(IDX, I) NOT = SPACES
                *> Write Experience header
               MOVE SPACES TO WS-LINE
               STRING "Experience #" DELIMITED BY SIZE
                      FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
                      INTO WS-LINE
               PERFORM WRITE-LN

               *> Write Job Title
               MOVE SPACES TO WS-LINE
               STRING "  Job Title: " DELIMITED BY SIZE
                      FUNCTION TRIM(P-JOB-TITLE(IDX, I)) DELIMITED BY SIZE
                      INTO WS-LINE
               PERFORM WRITE-LN

               *> Write Company
               MOVE SPACES TO WS-LINE
               STRING "  Company: " DELIMITED BY SIZE
                      FUNCTION TRIM(P-JOB-COMPANY(IDX, I)) DELIMITED BY SIZE
                      INTO WS-LINE
               PERFORM WRITE-LN

               *> Write Dates
               MOVE SPACES TO WS-LINE
               STRING "  Dates: " DELIMITED BY SIZE
                      FUNCTION TRIM(P-JOB-DURATION(IDX, I)) DELIMITED BY SIZE
                      INTO WS-LINE
               PERFORM WRITE-LN

               *> Write Description
               MOVE SPACES TO WS-LINE
               STRING "  Description: " DELIMITED BY SIZE
                      FUNCTION TRIM(P-JOB-DESCRIPTION(IDX, I)) DELIMITED BY SIZE
                      INTO WS-LINE
               PERFORM WRITE-LN
            ELSE
               MOVE SPACES TO WS-LINE
               STRING "Experience #" DELIMITED BY SIZE
                      FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
                      ": N/A" DELIMITED BY SIZE
                      INTO WS-LINE
               PERFORM WRITE-LN
            END-IF
     END-PERFORM

     *> Display Education entries
     MOVE 1 TO I
     PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3
         MOVE I TO I-DISPLAY
         IF P-DEGREE-TITLE(IDX, I) NOT = SPACES
          *> Write Education header
         MOVE SPACES TO WS-LINE
         STRING "Degree #" DELIMITED BY SIZE
             FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
             INTO WS-LINE
         PERFORM WRITE-LN

         *> Write Degree
         MOVE SPACES TO WS-LINE
         STRING "  Degree: " DELIMITED BY SIZE
             FUNCTION TRIM(P-DEGREE-TITLE(IDX, I)) DELIMITED BY SIZE
             INTO WS-LINE
         PERFORM WRITE-LN

         *> Write University
         MOVE SPACES TO WS-LINE
         STRING "  University: " DELIMITED BY SIZE
             FUNCTION TRIM(P-DEGREE-SCHOOL(IDX, I)) DELIMITED BY SIZE
             INTO WS-LINE
         PERFORM WRITE-LN

         *> Write Years
         MOVE SPACES TO WS-LINE
         STRING "  Years: " DELIMITED BY SIZE
             FUNCTION TRIM(P-DEGREE-YEARS(IDX, I)) DELIMITED BY SIZE
             INTO WS-LINE
         PERFORM WRITE-LN
         ELSE
         MOVE SPACES TO WS-LINE
         STRING "Degree #" DELIMITED BY SIZE
             FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
             ": N/A" DELIMITED BY SIZE
             INTO WS-LINE
         PERFORM WRITE-LN
         END-IF
     END-PERFORM
    END-IF
    EXIT PARAGRAPH.

*> Main function to display skills options on "Select a skill to learn" page
LEARN-SKILL.
    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE SPACES TO WS-LINE
        MOVE "You are on the Learn a new skill page" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "Select one of six options" TO WS-LINE
        PERFORM WRITE-LN


        MOVE "     1.The Fastest hand - skill to close a browser tab exactly at the moment when the professor enters" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     2.Exam Vision - skill to instantly recognizes which chapter wasn’t studied… and that’s the one on the test" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     3.Caffeine Alchemist – skill transforms coffee into stress instead of productivity" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     4.Group Project Ghost – skill to disappear from group chats until the project is magically finished.(Author's choice)" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     5.Last-Minute Coder – skill to writes pseudo-code 2 hours before submission" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "     6.Return" TO WS-LINE
        PERFORM WRITE-LN

        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        MOVE WS-INPUT-LINE TO MAIN-CHOICE

        IF MAIN-CHOICE = "1"
            perform UNDER-CONSTRUCTION
        ELSE IF MAIN-CHOICE = "2"
            perform UNDER-CONSTRUCTION
        ELSE IF MAIN-CHOICE = "3"
            perform UNDER-CONSTRUCTION
        ELSE IF MAIN-CHOICE = "4"
            perform UNDER-CONSTRUCTION
        ELSE IF MAIN-CHOICE = "5"
            perform UNDER-CONSTRUCTION
        ELSE IF MAIN-CHOICE = "6"
            MOVE "You selected Return." TO WS-LINE
            PERFORM WRITE-LN
            perform MAIN-PAGE
        ELSE
            MOVE "Invalid choice." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    END-PERFORM.

    EXIT PARAGRAPH.
END PROGRAM INCOLLEGE.
