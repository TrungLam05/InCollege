IDENTIFICATION DIVISION.
PROGRAM-ID. ViewRequests.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
       SELECT CONNECTIONS-FILE ASSIGN TO "src/InCollege-Connections.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS CONN-STAT.
       SELECT OUTPUT-FILE ASSIGN TO "src/InCollege-Output.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS OUT-STAT.

DATA DIVISION.
FILE SECTION.
FD CONNECTIONS-FILE.
01 CONN-REC.
   05 SENDER-NAME        PIC X(80).
   05 RECIPIENT-NAME     PIC X(80).
   05 REQ-STATUS         PIC X(10).

FD OUTPUT-FILE.
01 OUT-REC               PIC X(256).

WORKING-STORAGE SECTION.
01 EOF             PIC X VALUE "N".
01 FOUND-REQUEST   PIC X VALUE "N".
01 WS-LINE         PIC X(256).
01 WS-CURRENT-NAME     PIC X(80).
01 CONN-STAT      PIC XX VALUE SPACES.
01 OUT-STAT       PIC XX VALUE SPACES.

LINKAGE SECTION.
01 L-CURRENT-FNAME   PIC X(40).
01 L-CURRENT-LNAME   PIC X(40).



PROCEDURE DIVISION USING L-CURRENT-FNAME L-CURRENT-LNAME.

       MOVE "N" TO FOUND-REQUEST
       MOVE "N" TO EOF

       *> String together current user's full name
       STRING FUNCTION TRIM(L-CURRENT-FNAME) DELIMITED BY SIZE
                " " DELIMITED BY SIZE
                FUNCTION TRIM(L-CURRENT-LNAME) DELIMITED BY SIZE
                INTO WS-CURRENT-NAME
       END-STRING

       MOVE"--- Pending Connection Requests ---" TO WS-LINE
       PERFORM WRITE-LN

       *> Check for connections requests for the current user
       OPEN INPUT CONNECTIONS-FILE
       IF CONN-STAT NOT = "00"
          MOVE "Error opening connections file." TO WS-LINE
          PERFORM WRITE-LN
          GOBACK
       END-IF

       PERFORM UNTIL EOF = "Y"
           READ CONNECTIONS-FILE
               AT END
                   MOVE "Y" TO EOF
               NOT AT END
                       *> Only show pending requests where current user is the recipient
                   IF FUNCTION TRIM(REQ-STATUS) = "PENDING"
                      AND (
                          FUNCTION TRIM(RECIPIENT-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                          OR FUNCTION TRIM(SENDER-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                      )
                           *> Check that the current user is actually the recipient
                       IF FUNCTION TRIM(RECIPIENT-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                           MOVE "Y" TO FOUND-REQUEST
                           STRING "You have a pending connection request from "
                                  FUNCTION TRIM(SENDER-NAME)
                                  DELIMITED BY SIZE
                                  INTO WS-LINE
                           END-STRING
                           PERFORM WRITE-LN
                       END-IF
                   END-IF
           END-READ
       END-PERFORM


         CLOSE CONNECTIONS-FILE

         IF FOUND-REQUEST = "N"
            MOVE "You have no pending connection requests at this time." TO WS-LINE
            PERFORM WRITE-LN
         END-IF

         GOBACK.

WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.
