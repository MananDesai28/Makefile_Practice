CC = gcc
CC_FLAGS = -Wall -Wextra -Wpedantic -Iinclude 
COMPILER = $(CC) $(CC_FLAGS)
SRC = $(wildcard src/*.c)
OBJ = $(SRC:src/%.c=obj/%.o)
TARGET = bin/arithmetic

arithmetic:$(TARGET)
obj/%.o: src/%.c
	$(COMPILER) -c $< -o $@
$(TARGET):$(OBJ)
	$(COMPILER) $^ -o $@
EXECUTE:
	./$(TARGET)
clean:
	rm obj/*.o $(TARGET)
