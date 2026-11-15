cmake_minimum_required(VERSION 3.31.6)
project(BZFlagDependencies)
include(ExternalProject)
include(sources.cmake)

# Handle copying license files as needed
set(LICENSE_INSTALL_PATH "${CMAKE_SOURCE_DIR}/licenses")
file(MAKE_DIRECTORY "${LICENSE_INSTALL_PATH}")
function(copy_license PROJECT_NAME LICENSE_FILE)
	if(IS_ABSOLUTE "${LICENSE_FILE}")
		set(_source_file "${LICENSE_FILE}")
	else()
		set(_source_file "${CMAKE_BINARY_DIR}/${PROJECT_NAME}/SRC/${PROJECT_NAME}/${LICENSE_FILE}")
	endif()
	add_custom_command(
		TARGET ${PROJECT_NAME} POST_BUILD
		COMMAND ${CMAKE_COMMAND} -E copy_if_different
			"${_source_file}"
			"${LICENSE_INSTALL_PATH}/${PROJECT_NAME}.txt"
		COMMENT "Copying license file for ${PROJECT_NAME}"
		BYPRODUCTS "${LICENSE_INSTALL_PATH}/${PROJECT_NAME}.txt"
	)
endfunction()


# Windows
if(MSVC)
	include(windows.cmake)
# macOS
elseif(APPLE)
	include(macos.cmake)
# Unsupported
else()
	message(FATAL_ERROR "Unsupported platform")
endif()