#!/usr/bin/bash

# Local build & run script

COMPILER="gcc"
SOURCE="main.c"
BUILD_DIRECTORY="bin"
TARGET="test"

# Build
$COMPILER $SOURCE -o ./"$BUILD_DIRECTORY"/"$TARGET"

# Run
echo -e "\n"
./"$BUILD_DIRECTORY"/"$TARGET"
