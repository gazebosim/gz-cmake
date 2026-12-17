# Configure this consumer project and check its output (run with cmake -P).
# The result is also written as a JUnit file, which is what the CI reads.
#
#   -DTEST_NAME=<name> -DRESULTS_DIR=<dir> -DBINARY_DIR=<dir>
#   -DPREFIX_PATH=<path> -DINSTALL_PREFIX=<path>
#   -DOPTIONAL_COMPONENTS=<components>
#   -DEXPECT_REGEX=<regex> (output must match) or
#   -DREJECT_REGEX=<regex> (output must not match)
execute_process(
  COMMAND ${CMAKE_COMMAND}
    -S ${CMAKE_CURRENT_LIST_DIR}
    -B ${BINARY_DIR}
    -DCMAKE_PREFIX_PATH=${PREFIX_PATH}
    -DCMAKE_INSTALL_PREFIX=${INSTALL_PREFIX}
    -DOPTIONAL_COMPONENTS=${OPTIONAL_COMPONENTS}
  OUTPUT_VARIABLE output
  ERROR_VARIABLE output
  RESULT_VARIABLE result)
message("${output}")

if(NOT result EQUAL 0)
  set(error "configuring the consumer failed")
elseif(DEFINED EXPECT_REGEX AND NOT output MATCHES "${EXPECT_REGEX}")
  set(error "the output does not match [${EXPECT_REGEX}]")
elseif(DEFINED REJECT_REGEX AND output MATCHES "${REJECT_REGEX}")
  set(error "the output matches [${REJECT_REGEX}]")
endif()

string(TIMESTAMP TEST_TIME)
if(error)
  configure_file(${CMAKE_CURRENT_LIST_DIR}/../junit_fail.xml.in
    ${RESULTS_DIR}/${TEST_NAME}.xml @ONLY)
  message(FATAL_ERROR "${TEST_NAME}: ${error}")
endif()
configure_file(${CMAKE_CURRENT_LIST_DIR}/../junit_pass.xml.in
  ${RESULTS_DIR}/${TEST_NAME}.xml @ONLY)
