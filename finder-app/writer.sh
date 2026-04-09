#!/bin/bash

if [ $# -ne 2 ]; then
    echo " Script has to be called with two arguments"
    exit 1
fi
if [ -z "$1" ]; then 
    echo "Error: first argument cannot be empty. The first argument should be a full path to a file (including filename)"
    exit 1
fi
if [ -z "$2" ]; then
    echo "Error: second argument cannot be empty"
    exit 1
fi

WRITEFILE=$1
WRITESTR=$2

mkdir -p "$(dirname "$WRITEFILE")"
if [ $? -ne 0 ]; then
    echo "Error: Directory cannot be created"
    exit 1
fi
echo "$WRITESTR" > "$WRITEFILE"
if [ $? -ne 0 ]; then
    echo "Error: File cannot be created"
    exit 1
fi
