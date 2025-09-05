cmake_minimum_required(VERSION 3.10)
project(helloapp)

find_package(hellolib REQUIRED)

add_executable(hello helloapp.cpp)

target_link_libraries(hello hellolib::hellolib)

install(TARGETS hello DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
