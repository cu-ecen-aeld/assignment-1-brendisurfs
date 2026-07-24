#!/bin/bash
#
writefile=$1
writestr=$2

if [[ -z "$writefile" ]] || [[ -z "$writestr" ]]; then
    echo "Invalid or incorrect number of arguments"
    exit 1
fi

if [[ ! -f "$writefile" ]]; then
    echo "No such file exists, making it happen captain"
    did_write=$(touch "$writefile")
    if [[ ! "$did_write" ]]; then
        echo "Could not touch file"
        exit 1
    fi
fi

full_dir=$(dirname $(realpath "$writefile"))
echo "$full_dir"

echo "Writing text to file"
echo "$writestr" >> "$writefile"
