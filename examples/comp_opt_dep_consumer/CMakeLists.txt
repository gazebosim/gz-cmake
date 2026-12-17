# Configure-only consumer run by ctest (see examples/CMakeLists.txt).
cmake_minimum_required(VERSION 3.22.1 FATAL_ERROR)
project(comp_opt_dep_consumer NONE)
find_package(gz-comp_opt_dep REQUIRED OPTIONAL_COMPONENTS ${OPTIONAL_COMPONENTS})
