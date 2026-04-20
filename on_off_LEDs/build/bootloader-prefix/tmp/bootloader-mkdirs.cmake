# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/home/johncd/esp/esp-idf/components/bootloader/subproject"
  "/home/johncd/proyectos_ESP32/on_off_LEDs/build/bootloader"
  "/home/johncd/proyectos_ESP32/on_off_LEDs/build/bootloader-prefix"
  "/home/johncd/proyectos_ESP32/on_off_LEDs/build/bootloader-prefix/tmp"
  "/home/johncd/proyectos_ESP32/on_off_LEDs/build/bootloader-prefix/src/bootloader-stamp"
  "/home/johncd/proyectos_ESP32/on_off_LEDs/build/bootloader-prefix/src"
  "/home/johncd/proyectos_ESP32/on_off_LEDs/build/bootloader-prefix/src/bootloader-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/johncd/proyectos_ESP32/on_off_LEDs/build/bootloader-prefix/src/bootloader-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/johncd/proyectos_ESP32/on_off_LEDs/build/bootloader-prefix/src/bootloader-stamp${cfgdir}") # cfgdir has leading slash
endif()
