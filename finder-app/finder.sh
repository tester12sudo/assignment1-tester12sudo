#!/bin/bash

#Checks if script is called with two arguments
if [ $# -ne 2 ]; then
    echo "Script has to be called with two arguments. Try again."
    exit 1
fi
#Checks if first argument is a directory.
if [ ! -d "$1" ]; then
    echo "First argument must be a directory on the filesystem. Try again."
    exit 1
fi
#Checks if second argument is not empty
if [ -z "$2" ]; then
    echo "Second argument cannot be empty. Try again."
    exit 1
fi

#Search for given string in all files in directory
FILESDIR=$1;
SEARCHSTR=$2;

#Returns the number of files from the given directory and subdirectories
NUMFILES=$(find "$FILESDIR" -type f | wc -l | tr -d ' ')
#Returns the number of matching lines found in files
NUMLINES=$(grep -r "$SEARCHSTR" "$FILESDIR" | wc -l | tr -d ' ')

echo "The number of files are $NUMFILES and the number of matching lines are $NUMLINES"
