IDENTIFICATION DIVISION.
PROGRAM-ID. ViewRequests.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
       SELECT INPUT-FILE ASSIGN TO "src/InCollege-Test.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS IN-STAT.
       SELECT CONNECTIONS-FILE ASSIGN TO "src/InCollege-Connections.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS CONN-STAT.
       SELECT TEMP-CONN-FILE ASSIGN TO "src/InCollege-Connections-Temp.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS TEMP-STAT.
       SELECT OUTPUT-FILE ASSIGN TO "src/InCollege-Output.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS OUT-STAT.

DATA DIVISION.
FILE SECTION.
FD INPUT-FILE EXTERNAL.
01 IN-REC                PIC X(256).

FD CONNECTIONS-FILE.
01 CONN-REC.
   05 SENDER-NAME        PIC X(80).
   05 RECIPIENT-NAME     PIC X(80).
   05 REQ-STATUS         PIC X(10).

FD TEMP-CONN-FILE.
01 TEMP-CONN-REC.
   05 TEMP-SENDER-NAME      PIC X(80).
   05 TEMP-RECIPIENT-NAME   PIC X(80).
   05 TEMP-REQ-STATUS       PIC X(10).

FD OUTPUT-FILE EXTERNAL.
01 OUT-REC               PIC X(256).

WORKING-STORAGE SECTION.
01 EOF             PIC X VALUE "N".
01 EOF-INPUT       PIC X VALUE 'N' EXTERNAL.
01 FOUND-REQUEST   PIC X VALUE "N".
01 WS-LINE         PIC X(256).
01 WS-INPUT-LINE   PIC X(256).
01 WS-CURRENT-NAME     PIC X(80).
01 CONN-STAT      PIC XX VALUE SPACES.
01 TEMP-STAT      PIC XX VALUE SPACES.
01 OUT-STAT       PIC XX VALUE SPACES.
01 IN-STAT        PIC XX VALUE SPACES.
01 WS-CHOICE           PIC X(10).
01 WS-TEMP-SENDER      PIC X(80).
01 WS-TEMP-RECIPIENT   PIC X(80).
01 WS-TEMP-STATUS      PIC X(10).
01 REQUEST-TABLE.
   05 REQUEST-ENTRY OCCURS 5 TIMES.
      10 REQ-SENDER       PIC X(80).
      10 REQ-RECIPIENT    PIC X(80).
01 REQUEST-COUNT       PIC 9 VALUE 0.
01 REQ-IDX             PIC 9 VALUE 0.
01 WS-ACTION-TAKEN     PIC X VALUE 'N'.

LINKAGE SECTION.
01 L-CURRENT-FNAME   PIC X(40).
01 L-CURRENT-LNAME   PIC X(40).
01 L-REQUEST-TYPE    PIC X(10).



PROCEDURE DIVISION USING L-CURRENT-FNAME L-CURRENT-LNAME L-REQUEST-TYPE.

       MOVE "N" TO FOUND-REQUEST
       MOVE "N" TO EOF
       MOVE "N" TO EOF-INPUT
       MOVE 0 TO REQUEST-COUNT

       *> String together current user's full name
       STRING FUNCTION TRIM(L-CURRENT-FNAME) DELIMITED BY SIZE
                " " DELIMITED BY SIZE
                FUNCTION TRIM(L-CURRENT-LNAME) DELIMITED BY SIZE
                INTO WS-CURRENT-NAME
       END-STRING

       *> Only handle incoming requests with accept/reject
       IF FUNCTION TRIM(L-REQUEST-TYPE) = "INCOMING"
           PERFORM HANDLE-INCOMING-REQUESTS
       ELSE
           PERFORM DISPLAY-SENT-REQUESTS
       END-IF

       GOBACK.

*> New paragraph to handle incoming requests with accept/reject
HANDLE-INCOMING-REQUESTS.
       MOVE "--- Incoming Connection Requests ---" TO WS-LINE
       PERFORM WRITE-LN

       *> Open connections file to read pending requests
       OPEN INPUT CONNECTIONS-FILE
       IF CONN-STAT NOT = "00"
          MOVE "Error opening connections file." TO WS-LINE
          PERFORM WRITE-LN
          EXIT PARAGRAPH
       END-IF

       *> First pass: collect all incoming pending requests
       PERFORM UNTIL EOF = "Y"
              READ CONNECTIONS-FILE
                AT END
                     MOVE "Y" TO EOF
                NOT AT END
                     IF FUNCTION TRIM(REQ-STATUS) = "PENDING"
                        IF FUNCTION TRIM(RECIPIENT-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                           IF REQUEST-COUNT < 5
                              ADD 1 TO REQUEST-COUNT
                              MOVE SENDER-NAME TO REQ-SENDER(REQUEST-COUNT)
                              MOVE RECIPIENT-NAME TO REQ-RECIPIENT(REQUEST-COUNT)
                              MOVE "Y" TO FOUND-REQUEST
                           END-IF
                        END-IF
                     END-IF
              END-READ
       END-PERFORM
       CLOSE CONNECTIONS-FILE

       *> If no requests found, display message and exit
       IF FOUND-REQUEST = "N"
          MOVE "You have no pending incoming connection requests at this time." TO WS-LINE
          PERFORM WRITE-LN
          EXIT PARAGRAPH
       END-IF


       *> Process each request
       PERFORM VARYING REQ-IDX FROM 1 BY 1 UNTIL REQ-IDX > REQUEST-COUNT OR EOF-INPUT = 'Y'
           MOVE SPACES TO WS-LINE
           STRING "Request from: " DELIMITED BY SIZE
                  FUNCTION TRIM(REQ-SENDER(REQ-IDX)) DELIMITED BY SIZE
                  INTO WS-LINE
           END-STRING
           PERFORM WRITE-LN

           MOVE "1. Accept" TO WS-LINE
           PERFORM WRITE-LN
           MOVE "2. Reject" TO WS-LINE
           PERFORM WRITE-LN

           MOVE SPACES TO WS-LINE
           STRING "Enter your choice for " DELIMITED BY SIZE
                  FUNCTION TRIM(REQ-SENDER(REQ-IDX)) DELIMITED BY SIZE
                  ": " DELIMITED BY SIZE
                  INTO WS-LINE
           END-STRING
           PERFORM WRITE-LN

           PERFORM READ-NEXT
           IF EOF-INPUT = 'Y'
              EXIT PERFORM
           END-IF

           MOVE WS-INPUT-LINE TO WS-CHOICE

           PERFORM UNTIL WS-CHOICE = "1" OR WS-CHOICE = "2"
              IF WS-CHOICE = "1"
                 PERFORM ACCEPT-REQUEST
              ELSE IF WS-CHOICE = "2"
                 PERFORM REJECT-REQUEST
              ELSE
                 MOVE "Invalid choice. Please enter 1 (Accept) or 2 (Reject)." TO WS-LINE
                 PERFORM WRITE-LN
                 PERFORM READ-NEXT
                 IF EOF-INPUT = 'Y'
                    EXIT PERFORM
                 END-IF
                 MOVE WS-INPUT-LINE TO WS-CHOICE
              END-IF
           END-PERFORM

           MOVE SPACES TO WS-LINE
           MOVE "-----------------------------------" TO WS-LINE
           PERFORM WRITE-LN
       END-PERFORM

       EXIT PARAGRAPH.

*> Paragraph to display sent requests (original functionality)
DISPLAY-SENT-REQUESTS.
       OPEN INPUT CONNECTIONS-FILE
       IF CONN-STAT NOT = "00"
          MOVE "Error opening connections file." TO WS-LINE
          PERFORM WRITE-LN
          EXIT PARAGRAPH
       END-IF

       MOVE "--- Sent Connection Requests ---" TO WS-LINE
       PERFORM WRITE-LN

       PERFORM UNTIL EOF = "Y"
              READ CONNECTIONS-FILE
                AT END
                     MOVE "Y" TO EOF
                NOT AT END
                     IF FUNCTION TRIM(REQ-STATUS) = "PENDING"
                        IF FUNCTION TRIM(SENDER-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                           MOVE "Y" TO FOUND-REQUEST
                           STRING "You sent a connection request to "
                                  FUNCTION TRIM(RECIPIENT-NAME)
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
          MOVE "You have no pending sent connection requests at this time." TO WS-LINE
          PERFORM WRITE-LN
       END-IF

       EXIT PARAGRAPH.

*> Accept a connection request
ACCEPT-REQUEST.
       MOVE 'Y' TO WS-ACTION-TAKEN
       PERFORM UPDATE-CONNECTION-FILE

       MOVE SPACES TO WS-LINE
       STRING "Connection request from " DELIMITED BY SIZE
              FUNCTION TRIM(REQ-SENDER(REQ-IDX)) DELIMITED BY SIZE
              " accepted!" DELIMITED BY SIZE
              INTO WS-LINE
       END-STRING
       PERFORM WRITE-LN
       EXIT PARAGRAPH.

*> Reject a connection request
REJECT-REQUEST.
       MOVE 'N' TO WS-ACTION-TAKEN
       PERFORM UPDATE-CONNECTION-FILE

       MOVE SPACES TO WS-LINE
       STRING "Connection request from " DELIMITED BY SIZE
              FUNCTION TRIM(REQ-SENDER(REQ-IDX)) DELIMITED BY SIZE
              " rejected." DELIMITED BY SIZE
              INTO WS-LINE
       END-STRING
       PERFORM WRITE-LN
       EXIT PARAGRAPH.

*> Update the connections file (accept or reject)
UPDATE-CONNECTION-FILE.
       MOVE "N" TO EOF

       *> Open original file for reading
       OPEN INPUT CONNECTIONS-FILE
       IF CONN-STAT NOT = "00"
          MOVE "Error opening connections file." TO WS-LINE
          PERFORM WRITE-LN
          EXIT PARAGRAPH
       END-IF

       *> Open temp file for writing
       OPEN OUTPUT TEMP-CONN-FILE
       IF TEMP-STAT NOT = "00"
          MOVE "Error opening temp connections file." TO WS-LINE
          PERFORM WRITE-LN
          CLOSE CONNECTIONS-FILE
          EXIT PARAGRAPH
       END-IF

       *> Copy all records, modifying/skipping the target request
       PERFORM UNTIL EOF = "Y"
              READ CONNECTIONS-FILE
                AT END
                     MOVE "Y" TO EOF
                NOT AT END
                     *> Check if this is the request being processed
                     IF FUNCTION TRIM(SENDER-NAME) = FUNCTION TRIM(REQ-SENDER(REQ-IDX)) AND
                        FUNCTION TRIM(RECIPIENT-NAME) = FUNCTION TRIM(REQ-RECIPIENT(REQ-IDX)) AND
                        FUNCTION TRIM(REQ-STATUS) = "PENDING"
                        *> If accepting, change status to ACCEPTED and write
                        IF WS-ACTION-TAKEN = 'Y'
                           MOVE SENDER-NAME TO TEMP-SENDER-NAME
                           MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                           MOVE "ACCEPTED" TO TEMP-REQ-STATUS
                           WRITE TEMP-CONN-REC
                        END-IF
                        *> If rejecting (WS-ACTION-TAKEN = 'N'), skip writing (delete)
                     ELSE
                        *> Write all other records as-is
                        MOVE SENDER-NAME TO TEMP-SENDER-NAME
                        MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                        MOVE REQ-STATUS TO TEMP-REQ-STATUS
                        WRITE TEMP-CONN-REC
                     END-IF
              END-READ
       END-PERFORM

       CLOSE CONNECTIONS-FILE
       CLOSE TEMP-CONN-FILE

       *> Replace original Connections.txt file with temp file
       CALL "SYSTEM" USING "mv src/InCollege-Connections-Temp.txt src/InCollege-Connections.txt"

       EXIT PARAGRAPH.

READ-NEXT.
    READ INPUT-FILE
        AT END MOVE 'Y' TO EOF-INPUT
        NOT AT END
            MOVE IN-REC TO WS-INPUT-LINE
            MOVE WS-INPUT-LINE TO WS-LINE
            PERFORM WRITE-LN
    END-READ.

WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.