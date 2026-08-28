#!/bin/bash

project_dir=$1

if [ -e "$project_dir" ]
then
    echo "Total no. of files in the project: "
    ls "$project_dir" | wc -l
    echo "Total disk usage of the project:"
    du -sh "$project_dir" | awk {'print $1'}
    echo "All files sorted by modification time:"
    ls -lt "$project_dir" | tail -n +2
    echo "Analysis Completed"
else
    echo "$project_dir does not exist"
fi

