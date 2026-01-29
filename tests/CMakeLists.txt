include(FetchContent)

# Googletest
FetchContent_Declare(
  googletest
  URL https://github.com/google/googletest/archive/refs/tags/v1.14.0.zip
)
# On Windows generally, but harmless elsewhere:
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)

FetchContent_MakeAvailable(googletest)

add_executable(stock_sim_tests
  test_main.cpp
)

target_link_libraries(stock_sim_tests PRIVATE
  market_core
  GTest::gtest_main
)

target_compile_options(stock_sim_tests PRIVATE
  -Wall -Wextra -Wpedantic
)

enable_clang_tidy(stock_sim_tests)

include(GoogleTest)
gtest_discover_tests(stock_sim_tests)
