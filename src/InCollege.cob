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

DATA DIVISION.
FILE SECTION.
FD  INPUT-FILE.
01  IN-REC                  PIC X(256).
FD  OUTPUT-FILE.
01  OUT-REC                 PIC X(256).

WORKING-STORAGE SECTION.

*> File status variables
01  IN-STAT                 PIC XX VALUE ZEROS.
01  OUT-STAT                PIC XX VALUE ZEROS.

*> Input/Output control variables
01  WS-LINE                 PIC X(256) VALUE SPACES.
01  WS-INPUT-LINE           PIC X(256) VALUE SPACES.
01  EOF-INPUT               PIC X VALUE 'N'.

*> Menu variables
01  MAIN-CHOICE               PIC X(10) VALUE SPACES.

PROCEDURE DIVISION.
    PERFORM OPEN-FILES
    MOVE "Welcome to InCollege!" TO WS-LINE
    PERFORM WRITE-LN
    PERFORM MAIN-MENU
    MOVE "Thank you for using InCollege. Goodbye!" TO WS-LINE
    PERFORM WRITE-LN
    PERFORM CLOSE-FILES
    STOP RUN.

*>Open and close files
OPEN-FILES.
    OPEN INPUT  INPUT-FILE
         OUTPUT OUTPUT-FILE.
CLOSE-FILES.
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
END PROGRAM INCOLLEGE.
