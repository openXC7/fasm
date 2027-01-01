# The ANTLR 4.9.3 runtime asks for the OLD behaviour of policies that CMake 4
# no longer has. It builds without them.
file(READ CMakeLists.txt text)
string(REGEX REPLACE "CMAKE_POLICY\\(SET CMP[0-9]+ OLD\\)" "" text "${text}")
file(WRITE CMakeLists.txt "${text}")
