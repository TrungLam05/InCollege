IDENTIFICATION DIVISION.
PROGRAM-ID. BrowseJobs.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
    SELECT INPUT-FILE ASSIGN TO "src/InCollege-Test.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS IN-STAT.

    SELECT OUTPUT-FILE ASSIGN TO "src/InCollege-Output.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS OUT-STAT.

    SELECT JOBS-FILE ASSIGN TO "src/InCollege-Jobs.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS JOBS-STAT.

DATA DIVISION.
FILE SECTION.
FD INPUT-FILE EXTERNAL.
01 IN-REC                  PIC X(256).

FD OUTPUT-FILE EXTERNAL.
01 OUT-REC                 PIC X(256).

FD JOBS-FILE.
01 JOBS-REC.
   05 JOB-POSTER        PIC X(20).
   05 JOB-TITLE         PIC X(50).
   05 JOB-DESCRIPTION   PIC X(250).
   05 JOB-EMPLOYER      PIC X(25).
   05 JOB-LOCATION      PIC X(25).
   05 JOB-SALARY        PIC X(40).

WORKING-STORAGE SECTION.
01 IN-STAT             PIC XX VALUE ZEROS.
01 OUT-STAT            PIC XX VALUE ZEROS.
01 JOBS-STAT           PIC XX VALUE SPACES.

01 WS-LINE             PIC X(256) VALUE SPACES.
01 WS-INPUT-LINE       PIC X(256) VALUE SPACES.
01 EOF-INPUT           PIC X VALUE 'N'.
01 EOF-JOBS            PIC X VALUE 'N'.

*> Job listing variables
01 JOB-COUNT           PIC 99 VALUE 0.
01 JOB-TABLE.
   05 JOB-ENTRY OCCURS 99 TIMES.
      10 J-POSTER       PIC X(20).
      10 J-TITLE        PIC X(50).
      10 J-DESCRIPTION  PIC X(250).
      10 J-EMPLOYER     PIC X(25).
      10 J-LOCATION     PIC X(25).
      10 J-SALARY       PIC X(40).

01 WS-CHOICE           PIC 99 VALUE 0.
01 WS-DETAIL-CHOICE    PIC X(10) VALUE SPACES.
01 WS-USERNAME         PIC X(20) VALUE SPACES.
01 IDX                 PIC 99 VALUE 0.
01 I                   PIC 99 VALUE 0.
01 I-DISPLAY           PIC Z9.

LINKAGE SECTION.
01 L-USERNAME          PIC X(20).
01 L-EOF-INPUT         PIC X.

PROCEDURE DIVISION USING L-USERNAME L-EOF-INPUT.
MAIN-SECTION.
    MOVE L-USERNAME TO WS-USERNAME
    MOVE L-EOF-INPUT TO EOF-INPUT

    *> Open jobs file and load all jobs
    OPEN INPUT JOBS-FILE
    IF JOBS-STAT = "35"
        MOVE "No jobs have been posted yet." TO WS-LINE
        PERFORM WRITE-LN
        CLOSE JOBS-FILE
        MOVE EOF-INPUT TO L-EOF-INPUT
        GOBACK
    END-IF

    PERFORM LOAD-JOBS
    CLOSE JOBS-FILE

    *> Display job listings
    IF JOB-COUNT = 0
        MOVE "No jobs have been posted yet." TO WS-LINE
        PERFORM WRITE-LN
    ELSE
        PERFORM BROWSE-JOBS-MENU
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

*> Load all jobs from file into memory
LOAD-JOBS.
    MOVE 0 TO JOB-COUNT
    MOVE "N" TO EOF-JOBS
    PERFORM UNTIL EOF-JOBS = "Y" OR JOB-COUNT >= 99
        READ JOBS-FILE
            AT END
                MOVE 'Y' TO EOF-JOBS
            NOT AT END
                ADD 1 TO JOB-COUNT
                MOVE JOB-POSTER TO J-POSTER(JOB-COUNT)
                MOVE JOB-TITLE TO J-TITLE(JOB-COUNT)
                MOVE JOB-DESCRIPTION TO J-DESCRIPTION(JOB-COUNT)
                MOVE JOB-EMPLOYER TO J-EMPLOYER(JOB-COUNT)
                MOVE JOB-LOCATION TO J-LOCATION(JOB-COUNT)
                MOVE JOB-SALARY TO J-SALARY(JOB-COUNT)
        END-READ
    END-PERFORM
    EXIT PARAGRAPH.

*> Display job listings menu
BROWSE-JOBS-MENU.
    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE SPACES TO WS-LINE
        MOVE "--- Available Job Listings ---" TO WS-LINE
        PERFORM WRITE-LN

        *> Display all jobs with numbers
        PERFORM VARYING IDX FROM 1 BY 1 UNTIL IDX > JOB-COUNT
            MOVE IDX TO I-DISPLAY
            MOVE SPACES TO WS-LINE
            STRING FUNCTION TRIM(I-DISPLAY) DELIMITED BY SIZE
                   ". " DELIMITED BY SIZE
                   FUNCTION TRIM(J-TITLE(IDX)) DELIMITED BY SIZE
                   " at " DELIMITED BY SIZE
                   FUNCTION TRIM(J-EMPLOYER(IDX)) DELIMITED BY SIZE
                   " (" DELIMITED BY SIZE
                   FUNCTION TRIM(J-LOCATION(IDX)) DELIMITED BY SIZE
                   ")" DELIMITED BY SIZE
                   INTO WS-LINE
            PERFORM WRITE-LN
        END-PERFORM

        MOVE "-----------------------------" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "Enter job number to view details, or 0 to go back: " TO WS-LINE
        PERFORM WRITE-LN

        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF

        MOVE FUNCTION NUMVAL(WS-INPUT-LINE) TO WS-CHOICE

        IF WS-CHOICE = 0
            EXIT PERFORM
        ELSE IF WS-CHOICE > 0 AND WS-CHOICE <= JOB-COUNT
            PERFORM DISPLAY-JOB-DETAILS
        ELSE
            MOVE "Invalid choice. Please try again." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    END-PERFORM
    EXIT PARAGRAPH.

*> Display detailed information for a selected job
DISPLAY-JOB-DETAILS.
    MOVE SPACES TO WS-LINE
    MOVE "--- Job Details ---" TO WS-LINE
    PERFORM WRITE-LN

    MOVE SPACES TO WS-LINE
    STRING "Title: " DELIMITED BY SIZE
           FUNCTION TRIM(J-TITLE(WS-CHOICE)) DELIMITED BY SIZE
           INTO WS-LINE
    PERFORM WRITE-LN

    MOVE SPACES TO WS-LINE
    STRING "Description: " DELIMITED BY SIZE
           FUNCTION TRIM(J-DESCRIPTION(WS-CHOICE)) DELIMITED BY SIZE
           INTO WS-LINE
    PERFORM WRITE-LN

    MOVE SPACES TO WS-LINE
    STRING "Employer: " DELIMITED BY SIZE
           FUNCTION TRIM(J-EMPLOYER(WS-CHOICE)) DELIMITED BY SIZE
           INTO WS-LINE
    PERFORM WRITE-LN

    MOVE SPACES TO WS-LINE
    STRING "Location: " DELIMITED BY SIZE
           FUNCTION TRIM(J-LOCATION(WS-CHOICE)) DELIMITED BY SIZE
           INTO WS-LINE
    PERFORM WRITE-LN

    IF J-SALARY(WS-CHOICE) NOT = SPACES
        MOVE SPACES TO WS-LINE
        STRING "Salary: " DELIMITED BY SIZE
               FUNCTION TRIM(J-SALARY(WS-CHOICE)) DELIMITED BY SIZE
               INTO WS-LINE
        PERFORM WRITE-LN
    END-IF

    MOVE SPACES TO WS-LINE
    MOVE "-----------------------------" TO WS-LINE
    PERFORM WRITE-LN

    *> Show options after viewing job details
    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE "1. Apply for this job" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "2. Back to job listings" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "Enter your choice: " TO WS-LINE
        PERFORM WRITE-LN

        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF

        MOVE WS-INPUT-LINE TO WS-DETAIL-CHOICE

        IF WS-DETAIL-CHOICE = "1"
            CALL "ApplyJob" USING WS-USERNAME WS-CHOICE
                                  J-TITLE(WS-CHOICE)
                                  J-EMPLOYER(WS-CHOICE)
                                  J-LOCATION(WS-CHOICE)
                                  EOF-INPUT
            IF EOF-INPUT = 'Y'
                EXIT PERFORM
            END-IF
            EXIT PERFORM
        ELSE IF WS-DETAIL-CHOICE = "2"
            EXIT PERFORM
        ELSE
            MOVE "Invalid choice. Please try again." TO WS-LINE
            PERFORM WRITE-LN
        END-IF
    END-PERFORM

    EXIT PARAGRAPH.

END PROGRAM BrowseJobs.