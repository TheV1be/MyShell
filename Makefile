CC = gcc
CFLAGS = -Wall -Wextra -std=c17 -g -Iinclude
LDFLAGS = 
LDLIBS = 

TARGET = myshell
SRC_DIR = src
BUILD_DIR = build

# Automatically find all .c files in src/ and any subfolders
SRCS = $(shell find $(SRC_DIR) -name '*.c')
OBJS = $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SRCS))
DEPS = $(OBJS:.o=.d)

.PHONY: all clean run

all: $(TARGET)

# Link all object files into the final shell executable
$(TARGET): $(OBJS)
	$(CC) $(LDFLAGS) -o $@ $^ $(LDLIBS)

# Compile each .c file into build/ and generate header dependency files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

# Include auto-generated header dependencies so changing a .h file triggers a rebuild
-include $(DEPS)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf $(BUILD_DIR) $(TARGET)

