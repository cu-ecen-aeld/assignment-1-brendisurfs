#!/bin/bash
#
writefile=$1
writestr=$2

if [[ $# -lt 2 ]]; then
    echo "[writer] Invalid or incorrect number of arguments"
    exit 1
fi

full_dir=$(dirname "$writefile")

if [[ ! -d "$full_dir" ]]; then
    echo "[writer] making $full_dir ..."
    mkdir -p "$full_dir"
fi


if [[ ! -f "$writefile" ]]; then
    echo "[writer] $writefile No such file exists, making it happen captain"
    did_write=$(touch "$writefile")

    if [[ "$did_write" ]]; then
        echo "[writer] Could not touch file"
        exit 1
    fi
fi


echo "[writer] writing text to file"
echo "$writestr" > "$writefile"
