IDENTIFICATION DIVISION.
PROGRAM-ID. SendRequest.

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
   05  SENDER-NAME     PIC X(80).
   05  RECIPIENT-NAME  PIC X(80).
   05  REQ-STATUS      PIC X(10).

FD OUTPUT-FILE EXTERNAL.
01 OUT-REC               PIC X(256).

WORKING-STORAGE SECTION.
01 EOF             PIC X VALUE "N".
01 DUPLICATE-REQUEST PIC X VALUE "N".
01 WS-LINE         PIC X(256).
01 WS-SENDER-NAME  PIC X(81).
01 WS-TARGET-NAME  PIC X(81).
01 CONN-STAT       PIC XX VALUE SPACES.
01 OUT-STAT        PIC XX VALUE SPACES.

LINKAGE SECTION.
01 L-SENDER-FNAME    PIC X(40).
01 L-SENDER-LNAME    PIC X(40).
01 L-TARGET-FNAME    PIC X(40).
01 L-TARGET-LNAME    PIC X(40).



PROCEDURE DIVISION USING L-SENDER-FNAME L-SENDER-LNAME L-TARGET-FNAME L-TARGET-LNAME.

       MOVE "N" TO DUPLICATE-REQUEST
       MOVE "N" TO EOF

       *> String together sender's full name
       STRING FUNCTION TRIM(L-SENDER-FNAME) DELIMITED BY SIZE
              " " DELIMITED BY SIZE
              FUNCTION TRIM(L-SENDER-LNAME) DELIMITED BY SIZE
              INTO WS-SENDER-NAME
       END-STRING

       *> String together target recipeints full name
       STRING FUNCTION TRIM(L-TARGET-FNAME) DELIMITED BY SIZE
              " " DELIMITED BY SIZE
              FUNCTION TRIM(L-TARGET-LNAME) DELIMITED BY SIZE
              INTO WS-TARGET-NAME
       END-STRING

       *> Check if user is trying to send request to themself
       IF FUNCTION UPPER-CASE(FUNCTION TRIM(WS-SENDER-NAME)) = FUNCTION UPPER-CASE(FUNCTION TRIM(WS-TARGET-NAME))
           MOVE "You cannot send a connection request to yourself." TO WS-LINE
           PERFORM WRITE-LN
           GOBACK
       END-IF


       OPEN INPUT CONNECTIONS-FILE
       IF CONN-STAT NOT = "00"
          MOVE "Error opening connections file." TO WS-LINE
          PERFORM WRITE-LN
          GOBACK
       END-IF
       *> Check for duplicate requests
       PERFORM UNTIL EOF = "Y"
              READ CONNECTIONS-FILE
                AT END
                     MOVE "Y" TO EOF
                NOT AT END
                     *> Check if you have sent a request already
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

                     *> Check if already connected. Accepted not implemented yet.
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
           END-STRING
           PERFORM WRITE-LN
         END-IF

         GOBACK.

WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.
