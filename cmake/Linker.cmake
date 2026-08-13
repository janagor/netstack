macro(netstack_configure_linker project_name)
  set(netstack_USER_LINKER_OPTION
      "DEFAULT"
      CACHE STRING "Linker to be used")
  set(netstack_USER_LINKER_OPTION_VALUES
      "DEFAULT"
      "SYSTEM"
      "LLD"
      "GOLD"
      "BFD"
      "MOLD"
      "SOLD"
      "APPLE_CLASSIC"
      "MSVC")
  set_property(CACHE netstack_USER_LINKER_OPTION PROPERTY STRINGS ${netstack_USER_LINKER_OPTION_VALUES})
  list(
    FIND
    netstack_USER_LINKER_OPTION_VALUES
    ${netstack_USER_LINKER_OPTION}
    netstack_USER_LINKER_OPTION_INDEX)

  if(${netstack_USER_LINKER_OPTION_INDEX} EQUAL -1)
    message(
      STATUS
        "Using custom linker: '${netstack_USER_LINKER_OPTION}', explicitly supported entries are ${netstack_USER_LINKER_OPTION_VALUES}"
    )
  endif()

  set_target_properties(${project_name} PROPERTIES LINKER_TYPE "${netstack_USER_LINKER_OPTION}")
endmacro()
