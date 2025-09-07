*> This is free-form
IDENTIFICATION DIVISION.
PROGRAM-ID. INCOLLEGE.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
    SELECT INPUT-FILE ASSIGN TO "src/InCollege-Input.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS IN-STAT.
    SELECT OUTPUT-FILE ASSIGN TO "src/InCollege-Output.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS OUT-STAT.
    SELECT ACCOUNTS-FILE ASSIGN TO "src/InCollege-Accounts.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS ACC-STAT.

DATA DIVISION.
FILE SECTION.
FD  INPUT-FILE.
01  IN-REC                  PIC X(256).
FD  OUTPUT-FILE.
01  OUT-REC                 PIC X(256).
FD  ACCOUNTS-FILE.
01  ACC-REC.
    05 ACC-USERNAME        PIC X(20).
    05 ACC-PASSWORD        PIC X(50).

WORKING-STORAGE SECTION.

*> File status variables
01  IN-STAT                 PIC XX VALUE ZEROS.
01  OUT-STAT                PIC XX VALUE ZEROS.
01  ACC-STAT                PIC XX VALUE ZEROS.
*> Input/Output control variables
01  WS-LINE                 PIC X(256) VALUE SPACES.
01  WS-INPUT-LINE           PIC X(256) VALUE SPACES.
01  EOF-INPUT               PIC X VALUE 'N'.

*> Menu variables
01  MAIN-CHOICE               PIC X(10) VALUE SPACES.

*> Table for user accounts
01  USER-COUNT               PIC 9 VALUE 0.
01  USER-TABLE.
    05  USER-ENTRY OCCURS 5 TIMES.
        10 USERNAME          PIC X(20).
        10 PASSWORD          PIC X(50).

*> Indexing variables
01  IDX                    PIC 9 VALUE 0.

01  WS-USERNAME           PIC X(20) VALUE SPACES.
01  WS-PASSWORD           PIC X(50) VALUE SPACES.

*> Flag variables
01  FOUND-NAME          PIC X VALUE 'N'.
PROCEDURE DIVISION.
    PERFORM OPEN-FILES
    PERFORM LOAD-ACCOUNTS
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
    *>Handle accounts file open errors
    IF ACC-STAT = "35"
         CLOSE ACCOUNTS-FILE
    END-IF.
CLOSE-FILES.
    PERFORM SAVE-ACCOUNTS
    CLOSE INPUT-FILE OUTPUT-FILE.

*> Print a line to the output file and the console
WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.

*> Read the next line from the input file
READ-NEXT.
    READ INPUT-FILE
       AT END MOVE 'Y' TO EOF-INPUT
       NOT AT END MOVE IN-REC TO WS-INPUT-LINE
    END-READ.

MAIN-MENU.
    PERFORM UNTIL EOF-INPUT = 'Y'
        MOVE SPACES TO WS-LINE
        MOVE "Log In" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "Create New Account" TO WS-LINE
        PERFORM WRITE-LN
        MOVE "Enter your choice: " TO WS-LINE
        PERFORM WRITE-LN
        PERFORM READ-NEXT
        IF EOF-INPUT = 'Y'
            EXIT PERFORM
        END-IF
        MOVE WS-INPUT-LINE TO MAIN-CHOICE
        IF MAIN-CHOICE = "1"
            MOVE "You selected Log In." TO WS-LINE
            PERFORM WRITE-LN
        ELSE IF MAIN-CHOICE = "2"
            MOVE "You selected Create New Account." TO WS-LINE
            PERFORM WRITE-LN
        ELSE
            MOVE "Invalid choice. Please try again." TO WS-LINE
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
END PROGRAM INCOLLEGE.

USER-EXISTS.
    MOVE 'N' TO FOUND-NAME
    MOVE 0 TO IDX
    PERFORM UNTIL IDX = USER-COUNT OR FOUND-NAME = 'Y'
        ADD 1 TO IDX
        IF USERNAME(IDX) = WS-USERNAME
            MOVE 'Y' TO FOUND-NAME
        END-IF
    END-PERFORM.