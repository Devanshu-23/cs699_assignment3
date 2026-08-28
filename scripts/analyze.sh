#!/bin/bash

file="students.csv"

if [ -e "$file" ]
then
    echo "Total no. of lines:"
    cat "$file" | wc -l
	echo "Number of students belonging to the CSE department:"
	cat "$file" | grep "CSE" | wc -l
	echo "Number of students belonging to the EE department:"
	cat "$file" | grep "EE" | wc -l
	echo "Analysis Completed"
else
    echo "$file does not exist"
fi

