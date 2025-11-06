# COBOL InCollege Makefile

# Compiler
COBC = cobc

# Compiler flags
CFLAGS = -free

# Directories
SRC_DIR = src
BIN_DIR = bin
JOBS_DIR = Jobs
PROFILE_DIR = Profiles
MESSAGES_DIR = Messages

# Source files
MAIN_SRC = $(SRC_DIR)/InCollege.cob
SENDREQ_SRC = $(SRC_DIR)/${PROFILE_DIR}/SendRequest.cob
VIEWREQ_SRC = $(SRC_DIR)/${PROFILE_DIR}/ViewRequests.cob
VIEWNET_SRC = $(SRC_DIR)/${PROFILE_DIR}/ViewNetwork.cob
JOBS_SRC = $(SRC_DIR)/${JOBS_DIR}/Jobs.cob
BROWSEJOBS_SRC = $(SRC_DIR)/${JOBS_DIR}/BrowseJobs.cob
APPLYJOB_SRC = $(SRC_DIR)/${JOBS_DIR}/ApplyJob.cob
VIEWAPPS_SRC = $(SRC_DIR)/$(JOBS_DIR)/ViewApplications.cob
SENDMESSAGE_SRC = $(SRC_DIR)/$(MESSAGES_DIR)/SendMessage.cob
VIEWMESSAGES_SRC = $(SRC_DIR)/$(MESSAGES_DIR)/ViewMessages.cob

# Object files
SENDREQ_OBJ = $(BIN_DIR)/SendRequest.o
VIEWREQ_OBJ = $(BIN_DIR)/ViewRequests.o
VIEWNET_OBJ = $(BIN_DIR)/ViewNetwork.o
JOBS_OBJ = $(BIN_DIR)/Jobs.o
BROWSEJOBS_OBJ = $(BIN_DIR)/BrowseJobs.o
APPLYJOB_OBJ = $(BIN_DIR)/ApplyJob.o
VIEWAPPS_OBJ = $(BIN_DIR)/ViewApplications.o
SENDMESSAGE_OBJ = $(BIN_DIR)/SendMessage.o
VIEWMESSAGES_OBJ = $(BIN_DIR)/ViewMessages.o

# Executable
TARGET = $(BIN_DIR)/InCollege

# Default target
all: $(TARGET)

# Create bin directory if it doesn't exist
$(BIN_DIR):
	mkdir -p $(BIN_DIR)

# Compile SendRequest module
$(SENDREQ_OBJ): $(SENDREQ_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(SENDREQ_OBJ) $(SENDREQ_SRC)

# Compile ViewRequests module
$(VIEWREQ_OBJ): $(VIEWREQ_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(VIEWREQ_OBJ) $(VIEWREQ_SRC)

# Compile ViewNetwork module
$(VIEWNET_OBJ): $(VIEWNET_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(VIEWNET_OBJ) $(VIEWNET_SRC)

# Compile Jobs module
$(JOBS_OBJ): $(JOBS_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(JOBS_OBJ) $(JOBS_SRC)

# Compile BrowseJobs module
$(BROWSEJOBS_OBJ): $(BROWSEJOBS_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(BROWSEJOBS_OBJ) $(BROWSEJOBS_SRC)

# Compile ApplyJob module
$(APPLYJOB_OBJ): $(APPLYJOB_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(APPLYJOB_OBJ) $(APPLYJOB_SRC)

# Compile ViewApplications module
$(VIEWAPPS_OBJ): $(VIEWAPPS_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(VIEWAPPS_OBJ) $(VIEWAPPS_SRC)

# Compile SendMessage module
$(SENDMESSAGE_OBJ): $(SENDMESSAGE_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(SENDMESSAGE_OBJ) $(SENDMESSAGE_SRC)

# Compile ViewMessages module
$(VIEWMESSAGES_OBJ): $(VIEWMESSAGES_SRC) | $(BIN_DIR)
	$(COBC) -c $(CFLAGS) -o $(VIEWMESSAGES_OBJ) $(VIEWMESSAGES_SRC)

# Link everything to create executable
$(TARGET): $(MAIN_SRC) $(SENDREQ_OBJ) $(VIEWREQ_OBJ) $(VIEWNET_OBJ) $(JOBS_OBJ) $(BROWSEJOBS_OBJ) $(APPLYJOB_OBJ) $(VIEWAPPS_OBJ) $(SENDMESSAGE_OBJ) $(VIEWMESSAGES_OBJ)
	$(COBC) -x $(CFLAGS) -o $(TARGET) $(MAIN_SRC) $(SENDREQ_OBJ) $(VIEWREQ_OBJ) $(VIEWNET_OBJ) $(JOBS_OBJ) $(BROWSEJOBS_OBJ) $(APPLYJOB_OBJ) $(VIEWAPPS_OBJ) $(SENDMESSAGE_OBJ) $(VIEWMESSAGES_OBJ)

# Clean build artifacts
clean:
	rm -rf $(BIN_DIR)

# Rebuild from scratch
rebuild: clean all

# Run the program
run: $(TARGET)
	$(TARGET)

.PHONY: all clean rebuild run