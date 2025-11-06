IDENTIFICATION DIVISION.
PROGRAM-ID. ViewMessage.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
       SELECT OUTPUT-FILE ASSIGN TO "src/InCollege-Output.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS OUT-STAT.

       SELECT MESSAGES-FILE ASSIGN TO "src/InCollege-Messages.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS MSG-STAT.

DATA DIVISION.
FILE SECTION.
FD OUTPUT-FILE EXTERNAL.
01 OUT-REC                 PIC X(256).

FD MESSAGES-FILE.
01 MSG-REC.
   05 MSG-SENDER        PIC X(20).
   05 MSG-RECIPIENT     PIC X(20).
   05 MSG-MESSAGE       PIC X(200).
   05 MSG-TIMESTAMP     PIC X(20).

WORKING-STORAGE SECTION.
01 OUT-STAT            PIC XX VALUE ZEROS.
01 MSG-STAT            PIC XX VALUE SPACES.

01 WS-LINE             PIC X(256) VALUE SPACES.
01 EOF-MSG             PIC X VALUE 'N'.
01 FOUND-ANY           PIC X VALUE 'N'.
01 WS-USERNAME         PIC X(20) VALUE SPACES.

LINKAGE SECTION.
01 L-USERNAME          PIC X(20).

PROCEDURE DIVISION USING L-USERNAME.
MAIN-SECTION.
       MOVE FUNCTION TRIM(L-USERNAME) TO WS-USERNAME

       MOVE "--- Your Messages ---" to WS-LINE
       PERFORM WRITE-LN

       OPEN INPUT MESSAGES-FILE
       IF MSG-STAT NOT = "00" AND MSG-STAT NOT = "35"
           MOVE "Error opening messages file." TO WS-LINE
           PERFORM WRITE-LN
           GOBACK
       END-IF

       IF MSG-STAT = "35"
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
                   IF FUNCTION TRIM(MSG-RECIPIENT) =
                      FUNCTION TRIM(WS-USERNAME)
                      MOVE "Y" TO FOUND-ANY

                      MOVE SPACES TO WS-LINE
                      STRING "From: "
                             FUNCTION TRIM(MSG-SENDER)
                             DELIMITED BY size
                             INTO WS-LINE
                      END-STRING
                      PERFORM WRITE-LN

                      MOVE SPACES TO WS-LINE
                      STRING "Message: "
                             FUNCTION TRIM(MSG-MESSAGE)
                             DELIMITED BY size
                             INTO WS-LINE
                      END-STRING
                      PERFORM WRITE-LN

                      MOVE SPACE TO WS-LINE
                      STRING "Sent: "
                             FUNCTION TRIM(MSG-TIMESTAMP)
                             DELIMITED BY size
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
       END-IF

       GOBACK.


WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.
