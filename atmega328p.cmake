# Add as a toolchain file

set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR avr)
set(CMAKE_CROSSCOMPILING True)
set(CMAKE_C_COMPILER avr-gcc)
set(CMAKE_CXX_COMPILER avr-g++)
set(CMAKE_OBJCOPY avr-objcopy)

set(MCU atmega328p)
set(F_CPU 16000000UL)

function(require_variable name)
    if (NOT DEFINED ${name})
        message(FATAL_ERROR "Required variable '${name}' is not defined")
    endif()
endfunction()

function(atmega328p_compile_options target)
    target_compile_options(${target} PRIVATE
        -mmcu=${MCU}
        -Os
        -fno-rtti
        -fno-exceptions
        -ffunction-sections
        -fdata-sections
        -Wl,--gc-sections
        -flto
        -fuse-linker-plugin
    )
endfunction()

function(atmega328p_compile_definitions target)
    target_compile_definitions(${target} PRIVATE
        F_CPU=${F_CPU}
        ARDUINO=10819
        ARDUINO_AVR_UNO
    )
endfunction()

function(atmega328p_link_options target)
    target_link_options(${target} PRIVATE
        -mmcu=${MCU}
    )
endfunction()

function(atmega328p_objcopy target)
    add_custom_command(TARGET ${target} POST_BUILD
        COMMAND ${CMAKE_OBJCOPY} -O ihex -R .eeprom
        ${target} ${target}.hex
    )
endfunction()
