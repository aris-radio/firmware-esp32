# ARISR firmware for boards with an ESP32-S3 and an SX1262
cmake_minimum_required(VERSION 3.16)
file(STRINGS .version PROJECT_VER)
set(SDKCONFIG "${CMAKE_BINARY_DIR}/sdkconfig")                  # only the defaults count
set(COMPONENTS main esptool_py)                                # and what they need
include($ENV{IDF_PATH}/tools/cmake/project.cmake)
project(arisr-heltec-v3)
