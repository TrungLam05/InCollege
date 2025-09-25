IDENTIFICATION DIVISION.
PROGRAM-ID. ViewRequests.

DATA DIVISION.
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
       END STRING

       MOVE"--- Pending Connection Requests ---" TO WS-LINE
       PERFORM WRITE-LN

       *> Check for connections requests for the current user
       OPEN INPUT CONNECTIONS-FILE
       PERFORM UNTIL EOF = "Y"
              READ CONNECTIONS-FILE
                AT END
                     MOVE "Y" TO EOF
                NOT AT END
                     IF RECIPIENT-NAME = WS-CURRENT-NAME AND REQ-STATUS = "PENDING"
                       STRING "You have a pending request from "
                                SENDER-NAME DELIMITED BY SIZE
                                INTO WS-LINE
                         END STRING
                         PERFORM WRITE-LN
                         MOVE "Y" TO FOUND-REQUEST
                     END-IF
              END-READ
         END-PERFORM
         CLOSE CONNECTIONS-FILE

         IF FOUND-REQUEST = "N"
            MOVE "You have no pending connection requests at this time." TO WS-LINE
            PERFORM WRITE-LN
         END-IF

         GOBACK.