#!/usr/bin/bash

# C++ build script in Bash

# Compilation Parameters
compiler="g++-14"
b_dir="./bin"
src="./main.cpp"
out="./${b_dir}/test_bin"
std="c++23"

# Check if there's a bin directory

if [ ! -d "${b_dir}" ]; then 
	mkdir "$b_dir"
fi

# Build the test executable
$compiler $src    \
	-o $out   \
	-std=$std

# Run executable

exec "$out"
