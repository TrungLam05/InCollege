# COBOL InCollege Makefile

# Compiler
COBC = cobc

# Compiler flags
CFLAGS = -free

# Directories
SRC_DIR = src
BIN_DIR = bin

# Source files
MAIN_SRC = $(SRC_DIR)/InCollege.cob
SENDREQ_SRC = $(SRC_DIR)/SendRequest.cob
VIEWREQ_SRC = $(SRC_DIR)/ViewRequests.cob
VIEWNET_SRC = $(SRC_DIR)/ViewNetwork.cob
JOBS_SRC = $(SRC_DIR)/Jobs.cob
BROWSEJOBS_SRC = $(SRC_DIR)/BrowseJobs.cob

# Object files
SENDREQ_OBJ = $(BIN_DIR)/SendRequest.o
VIEWREQ_OBJ = $(BIN_DIR)/ViewRequests.o
VIEWNET_OBJ = $(BIN_DIR)/ViewNetwork.o
JOBS_OBJ = $(BIN_DIR)/Jobs.o
BROWSEJOBS_OBJ = $(BIN_DIR)/BrowseJobs.o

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

# Link everything to create executable
$(TARGET): $(MAIN_SRC) $(SENDREQ_OBJ) $(VIEWREQ_OBJ) $(VIEWNET_OBJ) $(JOBS_OBJ) $(BROWSEJOBS_OBJ)
	$(COBC) -x $(CFLAGS) -o $(TARGET) $(MAIN_SRC) $(SENDREQ_OBJ) $(VIEWREQ_OBJ) $(VIEWNET_OBJ) $(JOBS_OBJ) $(BROWSEJOBS_OBJ)

# Clean build artifacts
clean:
	rm -rf $(BIN_DIR)

# Rebuild from scratch
rebuild: clean all

# Run the program
run: $(TARGET)
	$(TARGET)

.PHONY: all clean rebuild run