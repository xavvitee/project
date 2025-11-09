CXX = g++
CXXFLAGS = -Iinclude -Wall -std=c++17

SRC = src/calculator.cpp src/main.cpp
OBJ = $(SRC:.cpp=.o)
TARGET=calc.exe
LIB = libcalc.a

all: $(LIB) $(TARGET)

$(LIB): src/calculator.o
	ar rcs $(LIB) src/calculator.o

$(TARGET): src/main.o $(LIB)
	$(CXX) $(CXXFLAGS) -o $(TARGET) src/main.o -L. -lcalc

clean:
	rm -f src/*.o $(TARGET) $(LIB)