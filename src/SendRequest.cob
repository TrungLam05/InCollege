IDENTIFICATION DIVISION.
    PROGRAM-ID. SendRequest.

DATA DIVISION.
LINKAGE SECTION.
01 L-TARGET-FNAME    PIC X(40).
01 L-TARGET-LNAME    PIC X(40).

PROCEDURE DIVISION USING L-TARGET-FNAME L-TARGET-LNAME.

       MOVE "N" TO DUPLICATE-REQUEST
       MOVE "N" TO EOF

       *> String together target recipeints full name
       STRING FUNCTION TRIM(L-TARGET-FNAME) DELIMITED BY SIZE
              " " DELIMITED BY SIZE
              FUNCTION TRIM(L-TARGET-LNAME) DELIMITED BY SIZE
              INTO WS-TARGET-NAME
       END STRING

       *> String together sender's full name
       STRING FUNCTION TRIM(PRO-FIRST-NAME) DELIMITED BY SIZE
              " " DELIMITED BY SIZE
              FUNCTION TRIM(PRO-LAST-NAME) DELIMITED BY SIZE
              INTO WS-SENDER-NAME
       END STRING

       *> Check for duplicate requests
       OPEN INPUT CONNECTIONS-FILE
       PERFORM UNTIL EOF = "Y"
              READ CONNECTIONS-FILE
                AT END
                     MOVE "Y" TO EOF
                NOT AT END
                     *> Check if request already exists
                     IF (SENDER-NAME = WS-SENDER-NAME AND RECIPIENT-NAME = WS-TARGET-NAME AND REQ-STATUS = "PENDING")
                          MOVE "Y" TO DUPLICATE-REQUEST
                          MOVE "You've already sent a connection request to this user." TO WS-LINE
                          PERFORM WRITE-LN
                     END-IF

                     *> Check to see if person has already sent you a request
                     IF (SENDER-NAME = WS-TARGET-NAME AND RECIPIENT-NAME = WS-SENDER-NAME AND REQ-STATUS = "PENDING")
                          MOVE "Y" TO DUPLICATE-REQUEST
                          MOVE "This user has already sent you a connection request. Please check your pending requests." TO WS-LINE
                          PERFORM WRITE-LN
                     END-IF

                     *> Check if already connected
                     IF ((SENDER-NAME = WS-SENDER-NAME AND RECIPIENT-NAME = WS-TARGET-NAME) OR
                        (SENDER-NAME = WS-TARGET-NAME AND RECIPIENT-NAME = WS-SENDER-NAME)) AND REQ-STATUS = "ACCEPTED"
                          MOVE "Y" TO DUPLICATE-REQUEST
                          MOVE "You are already connected with this user." TO WS-LINE
                          PERFORM WRITE-LN
                     END-IF
              END-READ
         END-PERFORM
         CLOSE CONNECTIONS-FILE

         IF DUPLICATE-REQUEST = "N"
           OPEN EXTEND CONNECTIONS-FILE
           MOVE WS-SENDER-NAME TO SENDER-NAME
           MOVE WS-TARGET-NAME TO RECIPIENT-NAME
           MOVE "PENDING" TO REQ-STATUS
           WRITE CONN-REC
           CLOSE CONNECTIONS-FILE

           STRING "Connection request sent to "
                   WS-TARGET-NAME DELIMITED BY SIZE
                   INTO WS-LINE
           END STRING
           PERFORM WRITE-LN
         END-IF

         GOBACK.