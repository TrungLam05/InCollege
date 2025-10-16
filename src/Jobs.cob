IDENTIFICATION DIVISION.
PROGRAM-ID. Jobs.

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
01 WS-VALID-INPUT      PIC X VALUE 'N'.

*> Job posting variables
01 WS-USERNAME         PIC X(20) VALUE SPACES.
01 WS-JOB-TITLE        PIC X(60) VALUE SPACES.
01 WS-JOB-DESCRIPTION  PIC X(200) VALUE SPACES.
01 WS-JOB-EMPLOYER     PIC X(60) VALUE SPACES.
01 WS-JOB-LOCATION     PIC X(60) VALUE SPACES.
01 WS-JOB-SALARY       PIC X(40) VALUE SPACES.

LINKAGE SECTION.
01 L-USERNAME          PIC X(20).
01 L-EOF-INPUT         PIC X.

PROCEDURE DIVISION USING L-USERNAME L-EOF-INPUT.
MAIN-SECTION.
    MOVE L-USERNAME TO WS-USERNAME
    MOVE L-EOF-INPUT TO EOF-INPUT

    *> Open files (INPUT-FILE and OUTPUT-FILE are already open)
    OPEN EXTEND JOBS-FILE
    IF JOBS-STAT = "35"
        CLOSE JOBS-FILE
        OPEN OUTPUT JOBS-FILE
        CLOSE JOBS-FILE
        OPEN EXTEND JOBS-FILE
    END-IF

    PERFORM POST-JOB

    CLOSE JOBS-FILE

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

POST-JOB.
    MOVE SPACES TO WS-LINE
    MOVE "--- Post a Job/Internship ---" TO WS-LINE
    PERFORM WRITE-LN

    *> Get Job Title (Required)
    MOVE SPACES TO WS-JOB-TITLE
    PERFORM UNTIL WS-JOB-TITLE NOT = SPACES OR EOF-INPUT = 'Y'
        MOVE "Enter Job Title (required, max 50 chars): " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            MOVE "Job posting cancelled - Job Title not provided." TO WS-LINE
            PERFORM WRITE-LN
            EXIT PARAGRAPH
        END-IF

        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "Job Title is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 50
                MOVE "Job Title cannot be longer than 50 characters." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-TITLE
            END-IF
        END-IF
    END-PERFORM

    *> Get Description (Required)
    MOVE SPACES TO WS-JOB-DESCRIPTION
    PERFORM UNTIL WS-JOB-DESCRIPTION NOT = SPACES OR EOF-INPUT = 'Y'
        MOVE "Enter Job Description (required, max 250 chars): " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            MOVE "Job posting cancelled - Description not provided." TO WS-LINE
            PERFORM WRITE-LN
            EXIT PARAGRAPH
        END-IF

        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "Description is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 250
                MOVE "Description cannot be longer than 250 characters." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-DESCRIPTION
            END-IF
        END-IF
    END-PERFORM

    *> Get Employer (Required)
    MOVE SPACES TO WS-JOB-EMPLOYER
    PERFORM UNTIL WS-JOB-EMPLOYER NOT = SPACES OR EOF-INPUT = 'Y'
        MOVE "Enter Employer (required, max 25 chars): " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            MOVE "Job posting cancelled - Employer not provided." TO WS-LINE
            PERFORM WRITE-LN
            EXIT PARAGRAPH
        END-IF

        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "Employer is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 25
                MOVE "Employer cannot be longer than 25 characters." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-EMPLOYER
            END-IF
        END-IF
    END-PERFORM

    *> Get Location (Required)
    MOVE SPACES TO WS-JOB-LOCATION
    PERFORM UNTIL WS-JOB-LOCATION NOT = SPACES OR EOF-INPUT = 'Y'
        MOVE "Enter Location (required, max 25 chars): " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            MOVE "Job posting cancelled - Location not provided." TO WS-LINE
            PERFORM WRITE-LN
            EXIT PARAGRAPH
        END-IF

        IF FUNCTION TRIM(WS-INPUT-LINE) = SPACES
            MOVE "Location is required. Please enter it." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 25
                MOVE "Location cannot be longer than 25 characters." TO WS-LINE
                PERFORM WRITE-LN
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-LOCATION
            END-IF
        END-IF
    END-PERFORM

    *> Get Salary (Optional)
    MOVE SPACES TO WS-JOB-SALARY
    MOVE 'N' TO WS-VALID-INPUT
    PERFORM UNTIL WS-VALID-INPUT = 'Y' OR EOF-INPUT = 'Y'
        MOVE "Enter Salary (optional, max 40 chars, blank to skip): " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF

        IF WS-INPUT-LINE = SPACES
            MOVE 'Y' TO WS-VALID-INPUT
        ELSE
            IF FUNCTION LENGTH(FUNCTION TRIM(WS-INPUT-LINE)) > 40
                MOVE "Salary cannot be longer than 40 characters." TO WS-LINE
                PERFORM WRITE-LN
                MOVE 'N' TO WS-VALID-INPUT
            ELSE
                MOVE FUNCTION TRIM(WS-INPUT-LINE) TO WS-JOB-SALARY
                MOVE 'Y' TO WS-VALID-INPUT
            END-IF
        END-IF
    END-PERFORM

    *> Save the job posting to file
    IF EOF-INPUT NOT = 'Y'
        MOVE WS-USERNAME TO JOB-POSTER
        MOVE WS-JOB-TITLE TO JOB-TITLE
        MOVE WS-JOB-DESCRIPTION TO JOB-DESCRIPTION
        MOVE WS-JOB-EMPLOYER TO JOB-EMPLOYER
        MOVE WS-JOB-LOCATION TO JOB-LOCATION
        MOVE WS-JOB-SALARY TO JOB-SALARY

        WRITE JOBS-REC

        MOVE SPACES TO WS-LINE
        MOVE "Job posted successfully!" TO WS-LINE
        PERFORM WRITE-LN
    END-IF

    EXIT PARAGRAPH.

END PROGRAM Jobs.