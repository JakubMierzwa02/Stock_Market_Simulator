function(enable_clang_tidy target_name)
  if(NOT ENABLE_TIDY)
    return()
  endif()

  find_program(CLANG_TIDY_EXE NAMES clang-tidy)
  if(NOT CLANG_TIDY_EXE)
    message(WARNING "clang-tidy not found in PATH. ENABLE_TIDY=ON but clang-tidy is missing.")
    return()
  endif()

  set_target_properties(${target_name} PROPERTIES
    CXX_CLANG_TIDY "${CLANG_TIDY_EXE}"
  )
endfunction()