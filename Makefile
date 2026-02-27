# ============================
#   Compiler Settings
# ============================
CC      = gcc
CFLAGS  = -std=c11 -Wall -Wextra -O2
TARGET  = game

# ============================
#   Directories
# ============================
SRC_DIR     = src
ECS_DIR     = ecs
BUILD_DIR   = build

# ============================
#   Auto-detect all .c files
# ============================
SRC = $(shell find $(SRC_DIR) $(ECS_DIR) -name "*.c")

# Convert each .c into a matching build/*.o path
OBJ = $(SRC:%=$(BUILD_DIR)/%.o)

# ============================
#   Build Rules
# ============================
all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $^

# Pattern rule: compile .c → build/.o
$(BUILD_DIR)/%.c.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

# ============================
#   Utility Commands
# ============================
clean:
	rm -rf $(BUILD_DIR) $(TARGET)

run: all
	./$(TARGET)

.PHONY: all clean run
