cmake_minimum_required(VERSION 3.22.1 FATAL_ERROR)
project(gz-comp_opt_dep VERSION 0.1.0)
find_package(gz-cmake REQUIRED)
gz_configure_project(
  REPLACE_INCLUDE_PATH gz/comp_opt_dep
)
# FakeDep is only found while building this package, so a consumer of
# component [a] cannot find it (see examples/comp_opt_dep_consumer).
set(FakeDep_DIR "${CMAKE_CURRENT_SOURCE_DIR}/fake_dep")
gz_find_package(FakeDep CONFIG REQUIRED_BY a PKGCONFIG_IGNORE)
gz_configure_build(QUIT_IF_BUILD_ERRORS
  COMPONENTS a)
gz_create_packages()
