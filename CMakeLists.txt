cmake_minimum_required(VERSION 3.10)

project(lab2_part1)

add_library(hellolib STATIC src/hellolib.cpp)

add_executable(hello src/main.cpp)

target_include_directories(hellolib PUBLIC include)

target_link_libraries(hello PRIVATE hellolib)

set_target_properties(hello PROPERTIES CXX_STANDARD 17)
target_compile_features(hello PRIVATE cxx_std_17)

install(TARGETS hello DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
