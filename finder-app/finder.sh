#!/bin/bash

filesdir=$1
searchstr=$2

if [[ -z "$filesdir" ]]; then
    echo "Files is empty"
    exit 1
fi

if [[ -z "$searchstr" ]]; then
    echo "Search string is empty"
    exit 1
fi

# If the directory doesn't already exist, create it with parent directories
if [[ ! -d "$filesdir" ]]; then
    mkdir -p "$filesdir"
fi

# we grab the number of files and the number of matched lines
numfiles=$(ls -A "$filesdir" | wc -l)
matched_lines=$(grep -rni "$searchstr" "$filesdir" | wc -l)

if [[ "$matched_lines" == 0 ]]; then
    echo "No matched lines found"
    exit 1
fi
echo "The number of files are $numfiles and the number of matching lines are $matched_lines in the files"
