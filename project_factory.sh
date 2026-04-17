#!/bin/bash

# First, create the function to trap the SIGINT command

discard_on_interruption() {
	echo "Interruption detected! Archiving current state of program..."
	tar -czf "${PROJECT_DIR}_archive.tar.gz" "$PROJECT_DIR" 2>/dev/null
	rm -rf "$PROJECT_DIR"
	exit 1
}

# This is logic to tar (to Tape the archive) or zip the directory and then rm -rf the folder (rm - to remove the folder, -r - for deleting the folder and its contents, and -f - to forcefully delete the folders contents without having to ask "Are you sure for all files")

trap discard_on_interruption SIGINT

# utilization of the trap command to carry out the function when SIGINT is triggered

# Collecting User input using read -p (read - used to store a variable when the user hits "Enter" after giving their input, -p - used to specify a prompt, so the user knows what type of input to give)

read -p "Enter a unique identifier for your project: " user_input
PROJECT_DIR="attendance_tracker_$user_input"

# Creatinf the necessary files and directories after collecting user input(mkdir - to make the directories using the file path "$PROJECT_DIR/directory", touch - to create the files using the file path "$PROJECT_DIR/files", $PROJECT_DIR - variable name used to store the name of the parent directory)

mkdir -p "$PROJECT_DIR/Helpers" "$PROJECT_DIR/reports"
#touch "$PROJECT_DIR/attendance_checker.py"

cp assets.csv "$PROJECT_DIR/Helpers/"
cp config.json "$PROJECT_DIR/Helpers/"
cp reports.log "$PROJECT_DIR/reports/"
cp attendance_checker.py "$PROJECT_DIR/"

# Using the sed command (sed - meaning Stream Editor used to read text, perform operations like find and replace and output results), -i - to tell the sed command to save th echanges directly into the file

read -p "Update Warning threshold (default 75): " warning_value
warning_value=${warning_value:-75}

# This is to set the warning value as 75, incase the user does not input a value

read -p "Update Failure threshold (default 50): " failure_value
failure_value=${failure_value:-50}

# This is to set the failure value as 50, incase the user does not input a value

sed -i "s/75/$warning_value/g" "$PROJECT_DIR/Helpers/config.json"
sed -i "s/50/$failure_value/g" "$PROJECT_DIR/Helpers/config.json"

# using sed -i, we can change the values by doing sed -i "s/75/$warning_value/g" "$PROJECT_DIR/Helpers/config.json" command. (s - to substitute, 75 - being the old or default value that is being changed, $warning_value or $failure_value - variables used to store the user input of the new value being passed, g (global) - used to replace every instance of the file )

if python3 --version &> /dev/null; then
	echo "Health check: Python3 is installed."
else
	echo "Warning: Python3 is missing."
fi

# if condition to check the python3 version, &> /dev/null - used to hide the actual version output so its possible to print a custom success message as required by the "Health check"

echo "Setup completed"
