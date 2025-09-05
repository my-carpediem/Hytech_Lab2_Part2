cmake_minimum_required(VERSION 3.10)
project(helloapp)

find_package(hellolib REQUIRED)

add_executable(helloapp helloapp.cpp)

target_link_libraries(helloapp hellolib::hellolib)

install(TARGETS helloapp DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
