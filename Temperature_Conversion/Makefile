CC = gcc
CC_FLAGS = -Wall -Wpedantic -Wextra -Iinclude
COMPILER = $(CC) $(CC_FLAGS)
SRC = $(wildcard src/*.c)
OBJ = $(patsubst src/%.c,obj/%.o,$(SRC))
TARGET = bin/temperature
all:$(TARGET)
obj/%.o:src/%.c
	$(COMPILER) -c $< -o $@
$(TARGET): $(OBJ)
	$(COMPILER) $^ -o $@
clean:
	rm -f $(OBJ) $(TARGET)
