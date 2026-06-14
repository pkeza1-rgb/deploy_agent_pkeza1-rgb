#!/bin/bash

cleanup() {
    echo ""
    echo "Interrupt detected, Archiving project"

    if [ -d "$project" ]; then
        tar -czf "${project}_archive.tar.gz" "$project"
        rm -rf "$project"
        echo "Project archived successfully."
    fi

    exit 1
}

trap cleanup SIGINT

read -p "Enter project name: " name
project="attendance_tracker_$name"

if python3 --version > /dev/null 2>&1; then
    echo "Python3 found."
else
    echo "Python3 missing."
fi

mkdir -p "$project/Helpers"
mkdir -p "$project/reports"

cp attendance_checker.py "$project/"
cp assets.csv "$project/Helpers/"
cp config.json "$project/Helpers/"
cp reports.log "$project/reports/"

read -p "Update thresholds? (y/n): " input

if [ "$choice" = "y" ]; then
    read -p "Warning threshold: " warning
    read -p "Failure threshold: " failure

    sed -i "s/\"warning\"[[:space:]]*:[[:space:]]*[0-9]\+/\"warning\": $warning/" "$project/Helpers/config.json"
    sed -i "s/\"failure\"[[:space:]]*:[[:space:]]*[0-9]\+/\"failure\": $failure/" "$project/Helpers/config.json"
fi

echo "Project setup done"
