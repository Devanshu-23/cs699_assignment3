#!/bin/bash

check_directory() {
    dir=$1
    if [ -e "$dir" ]
    then
        files=$( ls "$dir" | wc -l)
        size=$(du -sm "$dir" | awk {'print $1'})
    
        echo "Number of files: $files"
        echo "Disk usage: $size MB"

        if [ "$size" -lt 100 ]
        then
            echo "Directory is Small"
        elif [ "$size" -le 1024 ]
        then
            echo "Directory is Medium"
        else
            echo "Directory is Large"
        fi
    else
        echo "$dir does not exist"
    fi
}

for dir in "$@"
do
    check_directory "$dir"
done