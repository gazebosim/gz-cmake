
gz_add_component(a INTERFACE
  GET_TARGET_NAME a)

install(
  DIRECTORY include/
  DESTINATION "${GZ_INCLUDE_INSTALL_DIR_FULL}")
