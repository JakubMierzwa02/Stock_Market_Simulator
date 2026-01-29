cmake_minimum_required(VERSION 3.20)

project(stock_sim VERSION 0.1.0 LANGUAGES CXX)

option(ENABLE_TIDY "Enable clang-tidy (per target)" ON)
option(BUILD_PYTHON_BINDINGS "Build Python bindings (pybind11)" ON)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Nice default output dirs
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/out/lib")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/out/lib")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/out/bin")

# Enable testing
include(CTest)

# clang-tidy helper
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
include(ClangTidy)

add_subdirectory(src/market_core)

if(BUILD_TESTING)
  add_subdirectory(tests)
endif()

if(BUILD_PYTHON_BINDINGS)
  add_subdirectory(bindings/pybind)
endif()