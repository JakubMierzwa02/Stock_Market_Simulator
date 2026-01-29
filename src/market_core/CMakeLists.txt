add_library(market_core STATIC
  lib/main.cpp
)

target_include_directories(market_core
  PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}/include
)

# Basic warnings (GCC/Clang)
target_compile_options(market_core PRIVATE
  -Wall -Wextra -Wpedantic
)

enable_clang_tidy(market_core)