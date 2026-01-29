include(FetchContent)

# Python (MSYS2 MinGW Python should provide headers)
find_package(Python REQUIRED COMPONENTS Interpreter Development.Module)

# pybind11
FetchContent_Declare(
  pybind11
  URL https://github.com/pybind/pybind11/archive/refs/tags/v2.12.0.zip
)
FetchContent_MakeAvailable(pybind11)

pybind11_add_module(stock_sim_native MODULE
  module.cpp
)

target_link_libraries(stock_sim_native PRIVATE market_core)

target_compile_options(stock_sim_native PRIVATE
  -Wall -Wextra -Wpedantic
)

enable_clang_tidy(stock_sim_native)

# Copy built module into python_gui/app/_native so Python can import it
set(PY_NATIVE_DIR "${CMAKE_SOURCE_DIR}/python_gui/app/_native")
add_custom_command(TARGET stock_sim_native POST_BUILD
  COMMAND ${CMAKE_COMMAND} -E make_directory "${PY_NATIVE_DIR}"
  COMMAND ${CMAKE_COMMAND} -E copy_if_different
          "$<TARGET_FILE:stock_sim_native>"
          "${PY_NATIVE_DIR}"
)
