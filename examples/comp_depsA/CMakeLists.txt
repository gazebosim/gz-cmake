cmake_minimum_required(VERSION 3.22.1 FATAL_ERROR)
project(gz-comp_depsA VERSION 0.1.0)

if(POLICY CMP0219)
  cmake_policy(SET CMP0219 NEW)
endif()
find_package(gz-cmake REQUIRED)
gz_configure_project()
gz_find_package(gz-comp_deps REQUIRED REQUIRED_BY combined COMPONENTS parent child)
gz_configure_build(QUIT_IF_BUILD_ERRORS)

gz_add_component(first INTERFACE)
gz_add_component(second INTERFACE)
gz_add_component(combined INTERFACE DEPENDS_ON_COMPONENTS first second)

# gz_add_component writes the config that will be installed. Check complete
# statements in order, ignoring indentation and blank lines between them.
file(READ "${PROJECT_BINARY_DIR}/cmake/gz-comp_depsa-combined-config.cmake" config)
string(REGEX REPLACE "\n[ \t]+" "\n" config "${config}")
foreach(statement IN ITEMS
    [[find_package(gz-comp_deps ${gz_package_quiet} ${gz_package_required} COMPONENTS parent;child)]]
    [[if(NOT gz-comp_depsa_CONFIG_INCLUDED)]]
    [[find_package(gz-comp_depsa 0.1.0 EXACT ${gz_package_quiet} ${gz_package_required})]]
    [[endif()]]
    [[find_package(gz-comp_depsa 0.1.0 EXACT ${gz_package_quiet} ${gz_package_required} COMPONENTS first;second)]])
  string(FIND "${config}" "\n${statement}\n" position)
  if(position EQUAL -1)
    message(FATAL_ERROR "Missing or out-of-order dependency statement: ${statement}")
  endif()
  math(EXPR next "${position} + 1")
  string(SUBSTRING "${config}" ${next} -1 config)
endforeach()

gz_create_packages()
gz_create_docs()
