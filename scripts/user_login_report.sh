#!/bin/bash
echo "Currently logged in users"
users

echo "Currently Logged-in Users and their login times:"
who | awk '{print $1 " " $5}'

echo "Number of Logged-in Users:"
who | wc -l

echo "User $1:"
if users | grep $1
then
    echo "is logged in"
else
    echo "is not logged in"
fi

echo "The last 10 user logins:"
last -10

echo "unique users:"
last | awk '{print $1}' | sort -u

echo "Most recent logins:"
last | head