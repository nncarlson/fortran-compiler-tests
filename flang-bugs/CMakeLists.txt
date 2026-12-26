cmake_minimum_required(VERSION 3.9)

set(CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}/../cmake")
include(testing)

project(flang-bugs Fortran)

add_compiler_test(NAME flang-20250902 SOURCES flang-20250902.f90  RUN_ONLY
    LINK_FLAGS -Wl,-zexecstack PASS_REGULAR_EXPRESSION "42")
add_compiler_test(NAME flang-20250504 SOURCES mpi_bcast.f90 flang-20250504.F90  RUN_ONLY
    PASS_REGULAR_EXPRESSION "in mpi_bcast: buffer= 1.[0-9]* 3.[0-9]* 5.[0-9]*")

# These programs exit normally even when the compiler leaks memory.
find_program(VALGRIND_EXECUTABLE valgrind)
if(VALGRIND_EXECUTABLE)
  foreach(test IN ITEMS flang-20261222a flang-20261222b flang-20261226)
    add_executable(${test} ${test}.f90)
    add_test(NAME ${test}-run COMMAND "${VALGRIND_EXECUTABLE}"
        --leak-check=full --errors-for-leak-kinds=definite --error-exitcode=1
        $<TARGET_FILE:${test}>)
    set_tests_properties(${test}-run PROPERTIES LABELS "${PROJECT_NAME}")
  endforeach()
endif()
