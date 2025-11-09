cmake_minimum_required(VERSION 3.10)
project(calculator_project)

set(CMAKE_CXX_STANDARD 17)

# Вказуємо директорію для заголовків
include_directories(calculator.h)

# Створюємо статичну бібліотеку з calculator.cpp
add_library(calc src/calculator.cpp)

# Створюємо виконуваний файл з main.cpp
add_executable(calc_app src/main.cpp)

# Лінкуємо бібліотеку calc до виконуваного файлу
target_link_libraries(calc_app calc)
