#!/bin/bash

# 1. Check and install missing dependencies (git, gcc, make)
for pkg in git gcc make; do
    if ! command -v $pkg &> /dev/null; then
        echo "$pkg is missing. Installing..."
        sudo apt update && sudo apt install -y $pkg
    else
        echo "$pkg is already installed."
    fi
done

# 2. Ask user for installation path and clone the repo
read -p "Enter installation folder path (press Enter for current folder): " DIR
DIR=${DIR:-.}

mkdir -p "$DIR"
cd "$DIR"

git clone https://github.com
cd Makefile_Practice

# 3. Create missing build folders
mkdir -p bin obj lib
mkdir -p Arithmetic_Operations/bin Arithmetic_Operations/obj Arithmetic_Operations/lib
mkdir -p Temperature_Conversion/bin Temperature_Conversion/obj Temperature_Conversion/lib

# 4. Ask user what to build and run
echo ""
echo "Choose what to build and run:"
echo "1. Complete Project"
echo "2. Arithmetic Operations"
echo "3. Temperature Conversion"
read -p "Enter choice (1/2/3): " CHOICE

case $CHOICE in
    1)
        make
        ./bin/program
        ;;
    2)
        make -C Arithmetic_Operations
        ./Arithmetic_Operations/bin/arithmetic
        ;;
    3)
        make -C Temperature_Conversion
        ./Temperature_Conversion/bin/temperature
        ;;
    *)
        echo "Invalid choice."
        ;;
esac
