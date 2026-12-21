cmake_minimum_required(VERSION 3.16)
project(tdu1_d3d9_lights LANGUAGES CXX)

# TestDriveUnlimited.exe is 32-bit (Win32)
add_library(d3d9 SHARED tdu1_d3d9_lights.cpp tdu1_d3d9.def)
set_target_properties(d3d9 PROPERTIES OUTPUT_NAME "d3d9")
target_compile_features(d3d9 PRIVATE cxx_std_17)
target_link_libraries(d3d9 PRIVATE d3dcompiler user32)
