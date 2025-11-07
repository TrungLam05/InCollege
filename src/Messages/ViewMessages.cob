IDENTIFICATION DIVISION.
PROGRAM-ID. ViewMessages.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
    SELECT OUTPUT-FILE ASSIGN TO "src/InCollege-Output.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS OUT-STAT.
    SELECT MESSAGES-FILE ASSIGN TO "src/InCollege-Messages.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS MSG-STAT.
    SELECT TEMP-MESSAGES-FILE ASSIGN TO "src/InCollege-Temp-Messages.txt"
        ORGANIZATION IS LINE SEQUENTIAL
        FILE STATUS IS TEMP-STAT.

DATA DIVISION.
FILE SECTION.
FD  OUTPUT-FILE EXTERNAL.
01  OUT-REC                 PIC X(512).

FD  MESSAGES-FILE.
01  MSG-REC.
    05 MSG-SENDER        PIC X(20).
    05 MSG-RECIPIENT     PIC X(20).
    05 MSG-MESSAGE       PIC X(200).
    05 MSG-TIMESTAMP     PIC X(20).
    05 MSG-STATUS        PIC X(10).

FD  TEMP-MESSAGES-FILE.
01  TEMP-MSG-REC.
    05 TEMP-MSG-SENDER        PIC X(20).
    05 TEMP-MSG-RECIPIENT     PIC X(20).
    05 TEMP-MSG-MESSAGE       PIC X(200).
    05 TEMP-MSG-TIMESTAMP     PIC X(20).
    05 TEMP-MSG-STATUS        PIC X(10).

WORKING-STORAGE SECTION.
01  OUT-STAT            PIC XX VALUE ZEROS.
01  MSG-STAT            PIC XX VALUE SPACES.
01  TEMP-STAT           PIC XX VALUE SPACES.
01  WS-LINE             PIC X(256) VALUE SPACES.
01  EOF-MSG             PIC X VALUE 'N'.
01  FOUND-ANY           PIC X VALUE 'N'.
01  WS-USERNAME         PIC X(20) VALUE SPACES.

LINKAGE SECTION.
01  L-USERNAME          PIC X(64).

PROCEDURE DIVISION USING L-USERNAME.
MAIN-SECTION.
    MOVE FUNCTION TRIM(FUNCTION UPPER-CASE(L-USERNAME)) TO WS-USERNAME

    MOVE "--- Your Messages ---" TO WS-LINE
    PERFORM WRITE-LN

    *> First pass: Display messages
    OPEN INPUT MESSAGES-FILE

    IF MSG-STAT NOT = "00" AND MSG-STAT NOT = "35"
        MOVE "Error opening messages file." TO WS-LINE
        PERFORM WRITE-LN
        GOBACK
    END-IF

    *> If file doesn't exist, just show no messages
    IF MSG-STAT = "35"
        CLOSE MESSAGES-FILE
        MOVE "You have no messages at this time." TO WS-LINE
        PERFORM WRITE-LN
        GOBACK
    END-IF

    MOVE "N" TO EOF-MSG
    MOVE "N" TO FOUND-ANY

    PERFORM UNTIL EOF-MSG = "Y"
        READ MESSAGES-FILE
            AT END
                MOVE "Y" TO EOF-MSG
            NOT AT END
                IF FUNCTION TRIM(FUNCTION UPPER-CASE(MSG-RECIPIENT)) =
                   FUNCTION TRIM(WS-USERNAME)
                    MOVE "Y" TO FOUND-ANY

                    MOVE SPACES TO WS-LINE
                    STRING "From: "
                           FUNCTION TRIM(MSG-SENDER)
                           DELIMITED BY SIZE
                           INTO WS-LINE
                    END-STRING
                    PERFORM WRITE-LN

                    MOVE SPACES TO WS-LINE
                    STRING "Message: "
                           MSG-MESSAGE
                           DELIMITED BY SIZE
                           INTO WS-LINE
                    END-STRING
                    PERFORM WRITE-LN

                    MOVE SPACES TO WS-LINE
                    STRING "Sent: "
                           FUNCTION TRIM(MSG-TIMESTAMP)
                           DELIMITED BY SIZE
                           INTO WS-LINE
                    END-STRING
                    PERFORM WRITE-LN

                    MOVE "------------------------------" TO WS-LINE
                    PERFORM WRITE-LN
                END-IF
        END-READ
    END-PERFORM

    CLOSE MESSAGES-FILE

    IF FOUND-ANY = "N"
        MOVE "You have no messages at this time." TO WS-LINE
        PERFORM WRITE-LN
        GOBACK
    END-IF

    *> Second pass: Mark messages as read
    PERFORM MARK-MESSAGES-AS-READ

    GOBACK.

MARK-MESSAGES-AS-READ.
    *> Reopen messages file for reading
    OPEN INPUT MESSAGES-FILE

    IF MSG-STAT NOT = "00"
        *> If there's an error, just exit gracefully
        GOBACK
    END-IF

    *> Open temporary file for writing
    OPEN OUTPUT TEMP-MESSAGES-FILE

    IF TEMP-STAT NOT = "00"
        CLOSE MESSAGES-FILE
        GOBACK
    END-IF

    MOVE "N" TO EOF-MSG

    *> Read all messages and update status for current user's messages
    PERFORM UNTIL EOF-MSG = "Y"
        READ MESSAGES-FILE
            AT END
                MOVE "Y" TO EOF-MSG
            NOT AT END
                *> Copy to temp file, updating status if this is for current user
                MOVE MSG-SENDER TO TEMP-MSG-SENDER
                MOVE MSG-RECIPIENT TO TEMP-MSG-RECIPIENT
                MOVE MSG-MESSAGE TO TEMP-MSG-MESSAGE
                MOVE MSG-TIMESTAMP TO TEMP-MSG-TIMESTAMP

                *> Mark as READ if this message is for the current user
                IF FUNCTION TRIM(FUNCTION UPPER-CASE(MSG-RECIPIENT)) =
                   FUNCTION TRIM(WS-USERNAME)
                    MOVE "READ" TO TEMP-MSG-STATUS
                ELSE
                    MOVE MSG-STATUS TO TEMP-MSG-STATUS
                END-IF

                WRITE TEMP-MSG-REC
        END-READ
    END-PERFORM

    CLOSE MESSAGES-FILE
    CLOSE TEMP-MESSAGES-FILE

    *> Replace original file with updated file
    CALL "SYSTEM" USING
        BY CONTENT "mv src/InCollege-Temp-Messages.txt src/InCollege-Messages.txt"

    EXIT PARAGRAPH.

WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.

END PROGRAM ViewMessages.