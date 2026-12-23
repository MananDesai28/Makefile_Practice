CC = gcc
CFLAGS = -Wall -Wextra -Wpedantic -Iinclude -IArithmetic_Operations/include -ITemperature_Conversion/include
SRC1 = src/main.c
SRC2 = src/module_controller.c
OBJ1 = obj/main.o 
OBJ2 = obj/module_controller.o
TARGET = bin/program

ARITH_SRC = $(filter-out Arithmetic_Operations/src/arithmetic_main.c, $(wildcard Arithmetic_Operations/src/*.c))
TEMP_SRC = $(filter-out Temperature_Conversion/src/temperature_main.c, $(wildcard Temperature_Conversion/src/*.c))
ARITH_MAIN = $(filter-out Arithmetic_Operations/src/arithmetic_main.c, $(ARITH_SRC))
TEMP_MAIN = $(filter-out Temperature_Conversion/src/temperature_main.c), $(TEMP_SRC))

ARITH_OBJ = $(patsubst Arithmetic_Operations/src/%.c, Arithmetic_Operations/obj/%.o, $(ARITH_SRC))
TEMP_OBJ = $(patsubst Temperature_Conversion/src/%.c, Temperature_Conversion/obj/%.o, $(TEMP_SRC))
all:arithmetic	temperature	compile	Linking
arithmetic:
	$(MAKE) -C Arithmetic_Operations
temperature:
	$(MAKE) -C Temperature_Conversion

compile:$(SRC1) $(SRC2)
	$(CC) $(CFLAGS) -c $(SRC1) -o $(OBJ1)
	$(CC) $(CFLAGS) -c $(SRC2) -o $(OBJ2)

Linking: $(OBJ1) $(OBJ2) $(ARITH_OBJ) $(TEMP_OBJ)
	$(CC) $(CFLAGS) $(OBJ1) $(OBJ2) $(ARITH_OBJ) $(TEMP_OBJ) -o $(TARGET)
execute:
	./$(TARGET)
clean:
	rm -f $(OBJ1) $(OBJ2) $(TARGET)
	$(MAKE) -C Arithmetic_Operations clean
	$(MAKE) -C Temperature_Conversion clean
clean-arithmetic:
	$(MAKE) -C Arithmetic_Operations clean
clean-temperature:
	$(MAKE) -C Temperature_Conversion clean
rebuild:clean all
