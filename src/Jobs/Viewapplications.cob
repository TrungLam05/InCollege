IDENTIFICATION DIVISION.
PROGRAM-ID. ViewApplications.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
    SELECT INPUT-FILE ASSIGN TO "src/InCollege-Test.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS IN-STAT.

    SELECT OUTPUT-FILE ASSIGN TO "src/InCollege-Output.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS OUT-STAT.

    SELECT APPLICATIONS-FILE ASSIGN TO "src/InCollege-Applications.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS APP-STAT.

DATA DIVISION.
FILE SECTION.
FD INPUT-FILE EXTERNAL.
01 IN-REC                  PIC X(256).

FD OUTPUT-FILE EXTERNAL.
01 OUT-REC                 PIC X(256).

FD APPLICATIONS-FILE.
01 APP-REC.
   05 APP-USERNAME        PIC X(20).
   05 APP-JOB-ID          PIC X(3).
   05 APP-JOB-TITLE       PIC X(50).
   05 APP-JOB-EMPLOYER    PIC X(25).
   05 APP-JOB-LOCATION    PIC X(25).

WORKING-STORAGE SECTION.
01 IN-STAT             PIC XX VALUE ZEROS.
01 OUT-STAT            PIC XX VALUE ZEROS.
01 APP-STAT            PIC XX VALUE SPACES.

01 WS-LINE             PIC X(256) VALUE SPACES.
01 WS-INPUT-LINE       PIC X(256) VALUE SPACES.
01 EOF-INPUT           PIC X VALUE 'N'.
01 EOF-APP             PIC X VALUE 'N'.

01 WS-USERNAME         PIC X(20) VALUE SPACES.
01 WS-SHOW-PROMPT      PIC X VALUE 'Y'.
01 WS-USER-CHOICE      PIC X(10) VALUE SPACES.
01 APP-COUNT           PIC 99 VALUE 0.
01 APP-COUNT-DISPLAY   PIC Z9.
01 IDX                 PIC 99 VALUE 0.

*> Table to store user's applications
01 USER-APPS-TABLE.
   05 USER-APP OCCURS 99 TIMES.
      10 UA-JOB-ID       PIC X(3).
      10 UA-JOB-TITLE    PIC X(50).
      10 UA-JOB-EMPLOYER PIC X(25).
      10 UA-JOB-LOCATION PIC X(25).

LINKAGE SECTION.
01 L-USERNAME          PIC X(20).
01 L-SHOW-PROMPT       PIC X.
01 L-EOF-INPUT         PIC X.

PROCEDURE DIVISION USING L-USERNAME L-SHOW-PROMPT L-EOF-INPUT.
MAIN-SECTION.
    MOVE L-USERNAME TO WS-USERNAME
    MOVE L-SHOW-PROMPT TO WS-SHOW-PROMPT
    MOVE L-EOF-INPUT TO EOF-INPUT

    *> Load user's applications
    PERFORM LOAD-USER-APPLICATIONS

    *> Display the report
    PERFORM DISPLAY-APPLICATIONS-REPORT

    *> Only show menu if called from menu (not after applying)
    IF WS-SHOW-PROMPT = 'Y'
        PERFORM SHOW-MENU-OPTIONS
    END-IF

    MOVE EOF-INPUT TO L-EOF-INPUT
    GOBACK.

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

*> Load all applications for current user
LOAD-USER-APPLICATIONS.
    MOVE 0 TO APP-COUNT

    OPEN INPUT APPLICATIONS-FILE
    IF APP-STAT = "35"
        *> File doesn't exist, no applications
        CLOSE APPLICATIONS-FILE
        EXIT PARAGRAPH
    END-IF

    MOVE "N" TO EOF-APP
    PERFORM UNTIL EOF-APP = "Y" OR APP-COUNT >= 99
        READ APPLICATIONS-FILE
            AT END
                MOVE 'Y' TO EOF-APP
            NOT AT END
                IF APP-USERNAME = WS-USERNAME
                    ADD 1 TO APP-COUNT
                    MOVE FUNCTION NUMVAL(APP-JOB-ID) TO UA-JOB-ID(APP-COUNT)
                    MOVE APP-JOB-TITLE TO UA-JOB-TITLE(APP-COUNT)
                    MOVE APP-JOB-EMPLOYER TO UA-JOB-EMPLOYER(APP-COUNT)
                    MOVE APP-JOB-LOCATION TO UA-JOB-LOCATION(APP-COUNT)
                END-IF
        END-READ
    END-PERFORM

    CLOSE APPLICATIONS-FILE
    EXIT PARAGRAPH.

*> Display applications report
DISPLAY-APPLICATIONS-REPORT.
    MOVE SPACES TO WS-LINE
    MOVE "--- Your Job Applications ---" TO WS-LINE
    PERFORM WRITE-LN

    IF APP-COUNT = 0
        MOVE "You have not applied to any jobs yet." TO WS-LINE
        PERFORM WRITE-LN
    ELSE
        *> Display count
        MOVE APP-COUNT TO APP-COUNT-DISPLAY
        MOVE SPACES TO WS-LINE
        STRING "Total Applications: " DELIMITED BY SIZE
               FUNCTION TRIM(APP-COUNT-DISPLAY) DELIMITED BY SIZE
               INTO WS-LINE
        PERFORM WRITE-LN

        MOVE SPACES TO WS-LINE
        MOVE "-----------------------------" TO WS-LINE
        PERFORM WRITE-LN

        *> Display each application
        PERFORM VARYING IDX FROM 1 BY 1 UNTIL IDX > APP-COUNT
            MOVE IDX TO APP-COUNT-DISPLAY
            MOVE SPACES TO WS-LINE
            STRING "Application #" DELIMITED BY SIZE
                   FUNCTION TRIM(APP-COUNT-DISPLAY) DELIMITED BY SIZE
                   INTO WS-LINE
            PERFORM WRITE-LN

            MOVE SPACES TO WS-LINE
            STRING "  Job ID: " DELIMITED BY SIZE
                   UA-JOB-ID(IDX) DELIMITED BY SIZE
                   INTO WS-LINE
            PERFORM WRITE-LN

            MOVE SPACES TO WS-LINE
            STRING "  Title: " DELIMITED BY SIZE
                   FUNCTION TRIM(UA-JOB-TITLE(IDX)) DELIMITED BY SIZE
                   INTO WS-LINE
            PERFORM WRITE-LN

            MOVE SPACES TO WS-LINE
            STRING "  Employer: " DELIMITED BY SIZE
                   FUNCTION TRIM(UA-JOB-EMPLOYER(IDX)) DELIMITED BY SIZE
                   INTO WS-LINE
            PERFORM WRITE-LN

            MOVE SPACES TO WS-LINE
            STRING "  Location: " DELIMITED BY SIZE
                   FUNCTION TRIM(UA-JOB-LOCATION(IDX)) DELIMITED BY SIZE
                   INTO WS-LINE
            PERFORM WRITE-LN

            IF IDX < APP-COUNT
                MOVE SPACES TO WS-LINE
                MOVE "-----------------------------" TO WS-LINE
                PERFORM WRITE-LN
            END-IF
        END-PERFORM

        MOVE SPACES TO WS-LINE
        MOVE "-----------------------------" TO WS-LINE
        PERFORM WRITE-LN
    END-IF

    EXIT PARAGRAPH.

*> Show menu options after viewing report
SHOW-MENU-OPTIONS.
    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE "1. View report again" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "2. Return to Job Search Menu" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "Enter your choice: " TO WS-LINE
        PERFORM WRITE-LN

        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF

        MOVE WS-INPUT-LINE TO WS-USER-CHOICE

        IF WS-USER-CHOICE = "1"
            *> Display the report again
            PERFORM DISPLAY-APPLICATIONS-REPORT
        ELSE IF WS-USER-CHOICE = "2"
            EXIT PERFORM
        ELSE
            MOVE "Invalid choice. Please try again." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    END-PERFORM

    EXIT PARAGRAPH.

END PROGRAM ViewApplications.