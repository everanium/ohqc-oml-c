# Copyright (c) 2026 Andrey Kuvshinov
# Dual-licensed under Apache-2.0 OR MIT.

cmake_minimum_required(VERSION 3.16)
project(ohqc_oml VERSION 0.2.1 LANGUAGES C ASM)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/../ohqc-c/ohqc.h")
    set(OHQC_C_DEFAULT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../ohqc-c")
else()
    get_filename_component(_ohqc_oml_dir_name "${CMAKE_CURRENT_SOURCE_DIR}" NAME)
    string(REPLACE "-oml" "" _ohqc_base_dir_name "${_ohqc_oml_dir_name}")
    set(OHQC_C_DEFAULT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../${_ohqc_base_dir_name}")
endif()
set(OHQC_C_DIR "${OHQC_C_DEFAULT_DIR}" CACHE PATH "Path to ohqc-c directory")

set(OHQC_OML_C_SRCS
    constants.c
    cpu.c
    cpu_amd64.c
    cpu_arm64.c
    cpu_other.c
    ohqc_oml_purec.c
    ohqc_oml_amd64.c
    ohqc_oml_arm64.c
    ohqc_oml_other.c
    ${OHQC_C_DIR}/constants.c
    ${OHQC_C_DIR}/cpu.c
    ${OHQC_C_DIR}/cpu_amd64.c
    ${OHQC_C_DIR}/cpu_arm64.c
    ${OHQC_C_DIR}/cpu_other.c
    ${OHQC_C_DIR}/ohqc_purec.c
    ${OHQC_C_DIR}/ohqc_amd64.c
    ${OHQC_C_DIR}/ohqc_arm64.c
    ${OHQC_C_DIR}/ohqc_other.c
)

if(MSVC)
    if(CMAKE_SYSTEM_PROCESSOR MATCHES "AMD64|x86_64")
        enable_language(ASM_MASM)
        set(OHQC_OML_ASM_SRCS
            msvc/ohqc_oml_amd64.asm
            ${OHQC_C_DIR}/msvc/ohqc_amd64.asm
        )
    elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "ARM64|aarch64")
        enable_language(ASM_MARMASM)
        set(OHQC_OML_ASM_SRCS
            msvc/ohqc_oml_arm64.asm
            ${OHQC_C_DIR}/msvc/ohqc_arm64.asm
        )
    else()
        set(OHQC_OML_ASM_SRCS "")
    endif()
else()
    set(OHQC_OML_ASM_SRCS
        ohqc_oml_amd64.S
        ohqc_oml_arm64.S
        ${OHQC_C_DIR}/ohqc_amd64.S
        ${OHQC_C_DIR}/ohqc_arm64.S
    )
    set_source_files_properties(${OHQC_OML_ASM_SRCS} PROPERTIES LANGUAGE C)
endif()

add_library(ohqc_oml_static STATIC ${OHQC_OML_C_SRCS} ${OHQC_OML_ASM_SRCS})
set_target_properties(ohqc_oml_static PROPERTIES
    OUTPUT_NAME ohqc_oml
    POSITION_INDEPENDENT_CODE ON
    C_VISIBILITY_PRESET hidden
    VISIBILITY_INLINES_HIDDEN ON
)
target_compile_definitions(ohqc_oml_static PRIVATE "OHQC_API=")
target_include_directories(ohqc_oml_static PUBLIC ${CMAKE_CURRENT_SOURCE_DIR} PRIVATE ${OHQC_C_DIR})

add_library(ohqc_oml_shared SHARED ${OHQC_OML_C_SRCS} ${OHQC_OML_ASM_SRCS})
set_target_properties(ohqc_oml_shared PROPERTIES
    OUTPUT_NAME ohqc_oml
    VERSION ${PROJECT_VERSION}
    SOVERSION ${PROJECT_VERSION_MAJOR}
    C_VISIBILITY_PRESET hidden
    VISIBILITY_INLINES_HIDDEN ON
)
target_compile_definitions(ohqc_oml_shared PRIVATE OHQC_OML_SHARED_EXPORTS "OHQC_API=")
target_include_directories(ohqc_oml_shared PUBLIC ${CMAKE_CURRENT_SOURCE_DIR} PRIVATE ${OHQC_C_DIR})

if(WIN32)
    target_link_libraries(ohqc_oml_static PUBLIC bcrypt)
    target_link_libraries(ohqc_oml_shared PRIVATE bcrypt)
endif()

if(UNIX AND NOT APPLE)
    target_link_options(ohqc_oml_shared PRIVATE "-Wl,-z,relro,-z,now,-z,noexecstack")
endif()

if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
    include(CheckCCompilerFlag)
    set(OHQC_OML_WARN_FLAGS
        -Wpedantic -Wall -Wextra -Wconversion -Wsign-conversion -Wshadow -Wvla
        -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition
        -Wcast-qual -Wcast-align -Wundef -Wformat=2
        -fstrict-aliasing -Wstrict-aliasing=2 -fvisibility=hidden -Werror
    )
    set(OHQC_OML_CFI_FLAGS "")
    if(CMAKE_SYSTEM_PROCESSOR MATCHES "AMD64|x86_64")
        check_c_compiler_flag("-fcf-protection=full" OHQC_OML_HAS_CF_PROTECTION)
        if(OHQC_OML_HAS_CF_PROTECTION)
            list(APPEND OHQC_OML_WARN_FLAGS "-fcf-protection=full")
            list(APPEND OHQC_OML_CFI_FLAGS "-fcf-protection=full")
        endif()
    elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "ARM64|aarch64")
        check_c_compiler_flag("-mbranch-protection=standard" OHQC_OML_HAS_BRANCH_PROTECTION)
        if(OHQC_OML_HAS_BRANCH_PROTECTION)
            list(APPEND OHQC_OML_WARN_FLAGS "-mbranch-protection=standard")
            list(APPEND OHQC_OML_CFI_FLAGS "-mbranch-protection=standard")
        endif()
    endif()
    target_compile_options(ohqc_oml_static PRIVATE ${OHQC_OML_WARN_FLAGS})
    target_compile_options(ohqc_oml_shared PRIVATE ${OHQC_OML_WARN_FLAGS})
    target_link_options(ohqc_oml_shared PRIVATE -fvisibility=hidden ${OHQC_OML_CFI_FLAGS})
endif()

enable_testing()
find_package(Threads REQUIRED)

add_executable(ohqc_oml_test ohqc_oml_test.c)
target_include_directories(ohqc_oml_test PRIVATE ${OHQC_C_DIR})
target_link_libraries(ohqc_oml_test PRIVATE ohqc_oml_static Threads::Threads)
if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
    target_compile_options(ohqc_oml_test PRIVATE ${OHQC_OML_WARN_FLAGS})
endif()
add_test(NAME ohqc_oml_test COMMAND ohqc_oml_test)

add_executable(ohqc_oml_zeroize_test ohqc_oml_zeroize_test.c)
target_include_directories(ohqc_oml_zeroize_test PRIVATE ${OHQC_C_DIR})
target_link_libraries(ohqc_oml_zeroize_test PRIVATE ohqc_oml_static)
if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
    target_compile_options(ohqc_oml_zeroize_test PRIVATE ${OHQC_OML_WARN_FLAGS})
endif()
if(UNIX AND NOT APPLE)
    target_link_options(ohqc_oml_test PRIVATE "-Wl,-z,relro,-z,now,-z,noexecstack")
    target_link_options(ohqc_oml_zeroize_test PRIVATE "-Wl,-z,relro,-z,now,-z,noexecstack")
endif()
add_test(NAME ohqc_oml_zeroize_test COMMAND ohqc_oml_zeroize_test)
