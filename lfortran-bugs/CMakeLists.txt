cmake_minimum_required(VERSION 3.9)

set(CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}/../cmake")
include(testing)

project(lfortran-bug Fortran)

add_compiler_test(SOURCES lfortran-20261229a.f90 RUN_ONLY)
add_compiler_test(SOURCES lfortran-20261229b.f90 RUN_ONLY)
add_compiler_test(SOURCES lfortran-20261229c.f90 RUN_ONLY)

set_tests_properties(lfortran-20261229a-run lfortran-20261229b-run lfortran-20261229c-run
    PROPERTIES SKIP_RETURN_CODE 77)
