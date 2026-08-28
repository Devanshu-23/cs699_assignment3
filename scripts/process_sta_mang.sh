#!/bin/bash

process=$1

if ps -eo comm | grep -x "$process"
then
    echo "$process is running"
    ps -eo pid,%cpu,%mem,comm | awk -v p="$process" '$4 == p {print "PID: "$1" CPU usage: "$2" Mem usage: "$3}'
else 
    echo "$process is not running"
fi