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
       SELECT INPUT-FILE ASSIGN TO "src/InCollege-Input.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS IN-STAT.
       SELECT TEMP-CONNECTIONS-FILE ASSIGN TO "src/InCollege-Connections-Temp.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS TEMP-STAT.

DATA DIVISION.
FILE SECTION.
FD CONNECTIONS-FILE.
01 CONN-REC.
   05 SENDER-NAME        PIC X(80).
   05 RECIPIENT-NAME     PIC X(80).
   05 REQ-STATUS         PIC X(10).
FD TEMP-CONNECTIONS-FILE.
01 TEMP-REC.
   05 TEMP-SENDER-NAME     PIC X(80).
   05 TEMP-RECIPIENT-NAME  PIC X(80).
   05 TEMP-REQ-STATUS      PIC X(10).
FD OUTPUT-FILE EXTERNAL.
01 OUT-REC               PIC X(256).

FD INPUT-FILE EXTERNAL.
01 IN-REC                PIC X(256).

WORKING-STORAGE SECTION.
01 EOF             PIC X VALUE "N".
01 FOUND-REQUEST   PIC X VALUE "N".
01 FOUND-NETWORK   PIC X VALUE "N".
01 WS-LINE         PIC X(256).
01 WS-CURRENT-NAME     PIC X(80).
01 CONN-STAT      PIC XX VALUE SPACES.
01 OUT-STAT       PIC XX VALUE SPACES.
01 EOF-INPUT      PIC X VALUE "N".
01 WS-INPUT-LINE  PIC X(256).
01 IN-STAT        PIC XX VALUE SPACES.
01 TEMP-STAT      PIC XX VALUE SPACES.
01 USER-CHOICE    PIC X(1) VALUE SPACE.

LINKAGE SECTION.
01 L-CURRENT-FNAME   PIC X(40).
01 L-CURRENT-LNAME   PIC X(40).
01 L-REQUEST-TYPE    PIC X(10).



PROCEDURE DIVISION USING L-CURRENT-FNAME L-CURRENT-LNAME L-REQUEST-TYPE.
       MOVE "N" TO FOUND-REQUEST
       MOVE "N" TO EOF
       MOVE "N" TO FOUND-NETWORK

       *> String together current user's full name
       STRING FUNCTION TRIM(L-CURRENT-FNAME) DELIMITED BY SIZE
                " " DELIMITED BY SIZE
                FUNCTION TRIM(L-CURRENT-LNAME) DELIMITED BY SIZE
                INTO WS-CURRENT-NAME
       END-STRING

       OPEN INPUT CONNECTIONS-FILE
       IF CONN-STAT NOT = "00"
          MOVE "Error opening connections file." TO WS-LINE
          PERFORM WRITE-LN
          GOBACK
       END-IF

       OPEN OUTPUT TEMP-CONNECTIONS-FILE

       *> Display header bases on which request type we are in
       IF FUNCTION TRIM(L-REQUEST-TYPE) = "INCOMING"
           MOVE "--- Incoming Connection Requests ---" TO WS-LINE
       ELSE IF FUNCTION TRIM(L-REQUEST-TYPE) = "SENT"
           MOVE "--- Sent Connection Requests ---" TO WS-LINE
       ELSE
           MOVE "--- Network Connections ---" TO WS-LINE
       END-IF
       PERFORM WRITE-LN

       *> Read through connections file to find pending requests
       PERFORM UNTIL EOF = "Y"
              READ CONNECTIONS-FILE
                AT END
                     MOVE "Y" TO EOF
                NOT AT END
                     IF FUNCTION TRIM(REQ-STATUS) = "PENDING"
                        *> Handle incoming requests (user is recipient)
                        IF FUNCTION TRIM(L-REQUEST-TYPE) = "INCOMING"
                           IF FUNCTION TRIM(RECIPIENT-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                              MOVE "Y" TO FOUND-REQUEST
                              STRING "You have a pending connection request from "
                                     FUNCTION TRIM(SENDER-NAME)
                                     DELIMITED BY SIZE
                                     INTO WS-LINE
                              END-STRING
                              PERFORM WRITE-LN
                              MOVE "1. Accept" TO WS-LINE
                              PERFORM WRITE-LN
                              MOVE "2. Reject" TO WS-LINE
                              PERFORM WRITE-LN
                              MOVE "Enter your choice: " TO WS-LINE
                              PERFORM WRITE-LN

                              PERFORM READ-NEXT

                              IF EOF-INPUT = "Y"
                                   MOVE "No more input available. Exiting." TO WS-LINE
                                   PERFORM WRITE-LN
                              ELSE
                                   MOVE FUNCTION TRIM(WS-INPUT-LINE) TO USER-CHOICE

                                   IF USER-CHOICE = "1"
                                       STRING "Connection request from " FUNCTION TRIM(SENDER-NAME) " accepted." DELIMITED BY SIZE
                                              INTO WS-LINE
                                       END-STRING
                                       PERFORM WRITE-LN
                                       MOVE "---------------------------------------------------" TO WS-LINE
                                       PERFORM WRITE-LN
                                       MOVE "ACCEPTED" TO TEMP-REQ-STATUS
                                       MOVE SENDER-NAME TO TEMP-SENDER-NAME
                                       MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                                       WRITE TEMP-REC

                                   ELSE IF USER-CHOICE = "2"
                                        STRING "Connection request from " FUNCTION TRIM(SENDER-NAME) " rejected." DELIMITED BY SIZE
                                                 INTO WS-LINE
                                        END-STRING
                                        PERFORM WRITE-LN
                                        MOVE "---------------------------------------------------" TO WS-LINE
                                        PERFORM WRITE-LN
                                        *> Dont write to temp file, simulates deleting the connection request
                                        CONTINUE
                                   ELSE
                                        MOVE "Invalid choice. Please enter 1 or 2." TO WS-LINE
                                        PERFORM WRITE-LN

                                        PERFORM UNTIL USER-CHOICE = "1" OR USER-CHOICE = "2"
                                           PERFORM READ-NEXT
                                           IF EOF-INPUT  = "Y"
                                               *> Debugging statement
                                               MOVE "No more input available. Exiting." TO WS-LINE
                                               PERFORM WRITE-LN
                                               EXIT PERFORM
                                           ELSE
                                               MOVE FUNCTION TRIM(WS-INPUT-LINE) TO USER-CHOICE
                                               IF USER-CHOICE NOT = "1" AND USER-CHOICE NOT = "2"
                                                  MOVE "Invalid choice. Please enter 1 or 2." TO WS-LINE
                                                  PERFORM WRITE-LN
                                               END-IF
                                           END-IF
                                        END-PERFORM

                                        IF USER-CHOICE = "1"
                                           STRING "Connection request from " FUNCTION TRIM(SENDER-NAME) " accepted." DELIMITED BY SIZE
                                                  INTO WS-LINE
                                           END-STRING
                                           PERFORM WRITE-LN
                                           MOVE "---------------------------------------------------" TO WS-LINE
                                           PERFORM WRITE-LN
                                           MOVE "ACCEPTED" TO TEMP-REQ-STATUS
                                           MOVE SENDER-NAME TO TEMP-SENDER-NAME
                                           MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                                           WRITE TEMP-REC
                                        ELSE IF USER-CHOICE = "2"
                                           STRING "Connection request from " FUNCTION TRIM(SENDER-NAME) " rejected." DELIMITED BY SIZE
                                                  INTO WS-LINE
                                           END-STRING
                                           PERFORM WRITE-LN
                                           MOVE "---------------------------------------------------" TO WS-LINE
                                           PERFORM WRITE-LN
                                           CONTINUE
                                        END-IF
                                   END-IF
                           ELSE
                               *> Just copy the record over in order to keep it in the file
                               MOVE SENDER-NAME TO TEMP-SENDER-NAME
                               MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                               MOVE REQ-STATUS TO TEMP-REQ-STATUS
                               WRITE TEMP-REC
                           END-IF

                        *> Handle sent requests (user is sender)
                        ELSE IF FUNCTION TRIM(L-REQUEST-TYPE) = "SENT"
                           IF FUNCTION TRIM(SENDER-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                              MOVE "Y" TO FOUND-REQUEST
                              STRING "You sent a connection request to "
                                     FUNCTION TRIM(RECIPIENT-NAME)
                                     DELIMITED BY SIZE
                                     INTO WS-LINE
                              END-STRING
                              PERFORM WRITE-LN
                           END-IF
                           *> Just copy the record over in order to keep it in the file (same as previous else)
                           MOVE SENDER-NAME TO TEMP-SENDER-NAME
                           MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                           MOVE REQ-STATUS TO TEMP-REQ-STATUS
                           WRITE TEMP-REC

                        *> If not the current user, just copy the record over
                        ELSE
                           MOVE SENDER-NAME TO TEMP-SENDER-NAME
                           MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                           MOVE REQ-STATUS TO TEMP-REQ-STATUS
                           WRITE TEMP-REC
                        END-IF
                    ELSE IF FUNCTION TRIM(REQ-STATUS) = "ACCEPTED"
                       IF FUNCTION TRIM(L-REQUEST-TYPE) = "NETWORK"
                          IF FUNCTION TRIM(SENDER-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                             MOVE "Y" TO FOUND-NETWORK
                             MOVE SPACES TO WS-LINE
                             STRING "You are now connected with " FUNCTION TRIM(RECIPIENT-NAME) DELIMITED BY SIZE
                                    INTO WS-LINE
                             END-STRING
                             PERFORM WRITE-LN
                          ELSE IF FUNCTION TRIM(RECIPIENT-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                             MOVE "Y" TO FOUND-NETWORK
                             MOVE SPACES TO WS-LINE
                             STRING "You are now connected with " FUNCTION TRIM(SENDER-NAME) DELIMITED BY SIZE
                                    INTO WS-LINE
                             END-STRING
                             PERFORM WRITE-LN
                          END-IF
                       END-IF
                       MOVE SENDER-NAME TO TEMP-SENDER-NAME
                       MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                       MOVE REQ-STATUS TO TEMP-REQ-STATUS
                       WRITE TEMP-REC
                    *> Keep non-pending requests in the file for future reference
                    ELSE
                       MOVE SENDER-NAME TO TEMP-SENDER-NAME
                       MOVE RECIPIENT-NAME TO TEMP-RECIPIENT-NAME
                       MOVE REQ-STATUS TO TEMP-REQ-STATUS
                       WRITE TEMP-REC
                    END-IF
              END-READ
       END-PERFORM

       CLOSE CONNECTIONS-FILE
       CLOSE TEMP-CONNECTIONS-FILE
       *> Replace original connections file with updated temp file
       CALL "SYSTEM" USING BY CONTENT "mv src/InCollege-Connections-Temp.txt src/InCollege-Connections.txt".

       IF FOUND-REQUEST = "N"
          IF FUNCTION TRIM(L-REQUEST-TYPE) = "INCOMING"
              MOVE "You have no pending incoming connection requests at this time." TO WS-LINE
              PERFORM WRITE-LN
          ELSE IF FUNCTION TRIM(L-REQUEST-TYPE) = "SENT"
              MOVE "You have no pending sent connection requests at this time." TO WS-LINE
              PERFORM WRITE-LN
          END-IF
       END-IF
       IF FUNCTION TRIM(L-REQUEST-TYPE) = "NETWORK" AND FOUND-NETWORK = "N"
           MOVE "You have no connections in your network at this time." TO WS-LINE
           PERFORM WRITE-LN
       END-IF

       GOBACK.

WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.

READ-NEXT.
    READ INPUT-FILE
        AT END MOVE 'Y' TO EOF-INPUT
        NOT AT END
            MOVE IN-REC TO WS-INPUT-LINE
            MOVE WS-INPUT-LINE TO WS-LINE
            PERFORM WRITE-LN
    END-READ
    EXIT PARAGRAPH.
