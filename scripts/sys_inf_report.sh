#!/bin/bash

echo "Date and Time: $(date)"
echo "Logged-in User: $(whoami)"
echo "Hostname: $(hostname)"
echo "Current Directory: $(pwd)"
echo "Available Disk Space:"
df -h
echo "Available Memory:"
free -h
echo "System Uptime: $(uptime)"