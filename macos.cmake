set(OUTPUT_DIR macOS-$<IF:$<CONFIG:Debug>,debug,release>-arm64-x86_64)
set(CURL_TLS "OPENSSL")
set(MACOS_TARGET "10.13")


##############################################################################
# SDL 2
##############################################################################
set(EP_SDL2 "sdl2")
ExternalProject_Add(${EP_SDL2}
	URL		${SDL_URL}
	URL_HASH	${SDL_HASH}
	PREFIX		${CMAKE_CURRENT_BINARY_DIR}/${EP_SDL2}
	CMAKE_ARGS	-DCMAKE_INSTALL_PREFIX=${CMAKE_SOURCE_DIR}/${OUTPUT_DIR}
			-DCMAKE_OSX_ARCHITECTURES:STRING=arm64$<SEMICOLON>x86_64
			-DCMAKE_OSX_DEPLOYMENT_TARGET=${MACOS_TARGET}

			-DBUILD_SHARED_LIBS:BOOL=false
)
copy_license(${EP_SDL2} "LICENSE.txt")


##############################################################################
# GLEW
##############################################################################
set(EP_GLEW "glew")
ExternalProject_Add(${EP_GLEW}
	URL		${GLEW_URL}
	URL_HASH	${GLEW_HASH}
	PREFIX		${CMAKE_CURRENT_BINARY_DIR}/${EP_GLEW}
	SOURCE_SUBDIR	build/cmake
	CMAKE_ARGS	-DCMAKE_INSTALL_PREFIX=${CMAKE_SOURCE_DIR}/${OUTPUT_DIR}
			-DCMAKE_OSX_ARCHITECTURES:STRING=arm64$<SEMICOLON>x86_64
			-DCMAKE_OSX_DEPLOYMENT_TARGET=${MACOS_TARGET}

			-DCMAKE_POLICY_VERSION_MINIMUM=3.5
			-DBUILD_UTILS:BOOL=false
			-DBUILD_SHARED_LIBS:BOOL=false
)
copy_license(${EP_GLEW} "LICENSE.txt")


##############################################################################
# GLM
##############################################################################
set(EP_GLM "glm")
ExternalProject_Add(${EP_GLM}
	URL		${GLM_URL}
	URL_HASH	${GLM_HASH}
	PREFIX		${CMAKE_CURRENT_BINARY_DIR}/${EP_GLM}
	CMAKE_ARGS	-DCMAKE_INSTALL_PREFIX=${CMAKE_SOURCE_DIR}/${OUTPUT_DIR}
			-DCMAKE_OSX_ARCHITECTURES:STRING=arm64$<SEMICOLON>x86_64
			-DCMAKE_OSX_DEPLOYMENT_TARGET=${MACOS_TARGET}

			-DGLM_BUILD_LIBRARY:BOOL=false
)
copy_license(${EP_GLM} "copying.txt")


##############################################################################
# c-ares
##############################################################################
set(EP_CARES "c-ares")
ExternalProject_Add(${EP_CARES}
	URL		${CARES_URL}
	URL_HASH	${CARES_HASH}
	PREFIX		${CMAKE_CURRENT_BINARY_DIR}/${EP_CARES}
	CMAKE_ARGS	-DCMAKE_INSTALL_PREFIX=${CMAKE_SOURCE_DIR}/${OUTPUT_DIR}
			-DCMAKE_OSX_ARCHITECTURES:STRING=arm64$<SEMICOLON>x86_64
			-DCMAKE_OSX_DEPLOYMENT_TARGET=${MACOS_TARGET}

			-DCARES_BUILD_TOOLS:BOOL=false
			-DCARES_STATIC:BOOL=true
			-DCARES_SHARED:BOOL=false
)
copy_license(${EP_CARES} "LICENSE.md")
