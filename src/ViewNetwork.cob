IDENTIFICATION DIVISION.
PROGRAM-ID. ViewNetwork.

ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
    SELECT CONNECTIONS-FILE ASSIGN TO "src/InCollege-Connections.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS CONN-STAT.
    SELECT PROFILES-FILE ASSIGN TO "src/InCollege-Profiles.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS PRO-STAT.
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

FD PROFILES-FILE.
01 PRO-REC.
   05 PRO-USERNAME        PIC X(20).
   05 PRO-FIRST-NAME      PIC X(40).
   05 PRO-LAST-NAME       PIC X(40).
   05 PRO-UNIVERSITY      PIC X(60).
   05 PRO-GRAD-YEAR       PIC 9(4).
   05 PRO-MAJOR           PIC X(60).
   05 PRO-ABOUT-ME        PIC X(200).
   05 PRO-EXPERIENCE      PIC X(873).
   05 PRO-EDUCATION       PIC X(267).

FD OUTPUT-FILE EXTERNAL.
01 OUT-REC               PIC X(256).

WORKING-STORAGE SECTION.
01 EOF-CONN        PIC X VALUE "N".
01 EOF-PROF        PIC X VALUE "N".
01 FOUND-CONNECTION PIC X VALUE "N".
01 WS-LINE         PIC X(256).
01 WS-CURRENT-NAME PIC X(80).
01 CONN-STAT       PIC XX VALUE SPACES.
01 PRO-STAT        PIC XX VALUE SPACES.
01 OUT-STAT        PIC XX VALUE SPACES.

01 CONNECTED-USERS-TABLE.
   05 CONNECTED-USER OCCURS 5 TIMES.
      10 CONN-USER-NAME    PIC X(80).
01 CONN-COUNT      PIC 9 VALUE 0.
01 CONN-IDX        PIC 9 VALUE 0.

01 WS-TEMP-FNAME   PIC X(40).
01 WS-TEMP-LNAME   PIC X(40).
01 WS-TEMP-UNI     PIC X(60).
01 WS-TEMP-MAJOR   PIC X(60).
01 WS-FULL-NAME    PIC X(80).

LINKAGE SECTION.
01 L-CURRENT-FNAME   PIC X(40).
01 L-CURRENT-LNAME   PIC X(40).

PROCEDURE DIVISION USING L-CURRENT-FNAME L-CURRENT-LNAME.

       MOVE "N" TO FOUND-CONNECTION
       MOVE "N" TO EOF-CONN
       MOVE 0 TO CONN-COUNT

       *> String together current user's full name
       STRING FUNCTION TRIM(L-CURRENT-FNAME) DELIMITED BY SIZE
              " " DELIMITED BY SIZE
              FUNCTION TRIM(L-CURRENT-LNAME) DELIMITED BY SIZE
              INTO WS-CURRENT-NAME
       END-STRING

       *> Display header
       MOVE "--- Your Network ---" TO WS-LINE
       PERFORM WRITE-LN

       *> Open connections file
       OPEN INPUT CONNECTIONS-FILE
       IF CONN-STAT NOT = "00"
          MOVE "Error opening connections file." TO WS-LINE
          PERFORM WRITE-LN
          GOBACK
       END-IF

       *> Find all accepted connections
       PERFORM UNTIL EOF-CONN = "Y"
              READ CONNECTIONS-FILE
                AT END
                     MOVE "Y" TO EOF-CONN
                NOT AT END
                     IF FUNCTION TRIM(REQ-STATUS) = "ACCEPTED"
                        *> Check if current user is sender
                        IF FUNCTION TRIM(SENDER-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                           IF CONN-COUNT < 5
                              ADD 1 TO CONN-COUNT
                              MOVE RECIPIENT-NAME TO CONN-USER-NAME(CONN-COUNT)
                              MOVE "Y" TO FOUND-CONNECTION
                           END-IF
                        *> Check if current user is recipient
                        ELSE IF FUNCTION TRIM(RECIPIENT-NAME) = FUNCTION TRIM(WS-CURRENT-NAME)
                           IF CONN-COUNT < 5
                              ADD 1 TO CONN-COUNT
                              MOVE SENDER-NAME TO CONN-USER-NAME(CONN-COUNT)
                              MOVE "Y" TO FOUND-CONNECTION
                           END-IF
                        END-IF
                     END-IF
              END-READ
       END-PERFORM
       CLOSE CONNECTIONS-FILE

       *> If no connections found
       IF FOUND-CONNECTION = "N"
          MOVE "You have no connections yet." TO WS-LINE
          PERFORM WRITE-LN
          MOVE "--------------------" TO WS-LINE
          PERFORM WRITE-LN
          GOBACK
       END-IF

       *> Display each connection with details
       PERFORM VARYING CONN-IDX FROM 1 BY 1 UNTIL CONN-IDX > CONN-COUNT
           PERFORM DISPLAY-CONNECTION-DETAILS
       END-PERFORM

       MOVE "--------------------" TO WS-LINE
       PERFORM WRITE-LN

       GOBACK.

*> Display details for a single connection
DISPLAY-CONNECTION-DETAILS.
       MOVE "N" TO EOF-PROF
       MOVE SPACES TO WS-TEMP-FNAME WS-TEMP-LNAME WS-TEMP-UNI WS-TEMP-MAJOR

       *> Open profiles file to find user details
       OPEN INPUT PROFILES-FILE
       IF PRO-STAT NOT = "00"
          *> If profiles file doesn't exist, just show name
          STRING "Connected with: " DELIMITED BY SIZE
                 FUNCTION TRIM(CONN-USER-NAME(CONN-IDX)) DELIMITED BY SIZE
                 INTO WS-LINE
          END-STRING
          PERFORM WRITE-LN
          EXIT PARAGRAPH
       END-IF

       *> Search for the connected user's profile
       PERFORM UNTIL EOF-PROF = "Y"
              READ PROFILES-FILE
                AT END
                     MOVE "Y" TO EOF-PROF
                NOT AT END
                     *> Build full name from profile
                     STRING FUNCTION TRIM(PRO-FIRST-NAME) DELIMITED BY SIZE
                            " " DELIMITED BY SIZE
                            FUNCTION TRIM(PRO-LAST-NAME) DELIMITED BY SIZE
                            INTO WS-FULL-NAME
                     END-STRING

                     *> Check if this matches our connected user
                     IF FUNCTION TRIM(WS-FULL-NAME) = FUNCTION TRIM(CONN-USER-NAME(CONN-IDX))
                        MOVE PRO-FIRST-NAME TO WS-TEMP-FNAME
                        MOVE PRO-LAST-NAME TO WS-TEMP-LNAME
                        MOVE PRO-UNIVERSITY TO WS-TEMP-UNI
                        MOVE PRO-MAJOR TO WS-TEMP-MAJOR
                        MOVE "Y" TO EOF-PROF
                     END-IF
              END-READ
       END-PERFORM
       CLOSE PROFILES-FILE

       *> Display connection with details
       MOVE SPACES TO WS-LINE
       IF WS-TEMP-FNAME NOT = SPACES
          STRING "Connected with: " DELIMITED BY SIZE
                 FUNCTION TRIM(CONN-USER-NAME(CONN-IDX)) DELIMITED BY SIZE
                 " (University: " DELIMITED BY SIZE
                 FUNCTION TRIM(WS-TEMP-UNI) DELIMITED BY SIZE
                 ", Major: " DELIMITED BY SIZE
                 FUNCTION TRIM(WS-TEMP-MAJOR) DELIMITED BY SIZE
                 ")" DELIMITED BY SIZE
                 INTO WS-LINE
          END-STRING
       ELSE
          *> If profile not found, just show name
          STRING "Connected with: " DELIMITED BY SIZE
                 FUNCTION TRIM(CONN-USER-NAME(CONN-IDX)) DELIMITED BY SIZE
                 INTO WS-LINE
          END-STRING
       END-IF
       PERFORM WRITE-LN

       EXIT PARAGRAPH.

WRITE-LN.
    DISPLAY WS-LINE
    MOVE WS-LINE TO OUT-REC
    WRITE OUT-REC.