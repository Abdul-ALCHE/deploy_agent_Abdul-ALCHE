This project provides an automated "Project Factory" shell script (project_factory.sh), designed to bootstrap a Student Attendance Tracker environment. It automates directory creation, file organization, configuration updates, and system health checks to ensure a reliable and reproducible deployment process.

Prerequisites:

- A Linux or macOS environment (Bash shell).
- Python 3 installed (the script will perform a health check to verify this)
The source files (assets.csv , config.json , reports.log) must be in the same directory as the script.

How to Run the Script:

Ensure the script is executable:
- chmod +x setup_project.sh

Execute the script:
- ./setup_project.sh

- Follow the interactive prompts to enter your project identifier and update the attendance thresholds (Warning and Failure)

Features
Automated Architecture: Creates a standardized structure with Helpers/ and reports/ subdirectories
Dynamic Configuration: Uses sed to perform in-place updates of the config.json file based on user input
Environment Validation: Runs a "Health Check" using python3 --version to verify system readiness
Graceful Interrupt Handling: Implements a Signal Trap for SIGINT (Ctrl+C)

The Archive Feature (Process Management)
To maintain a clean workspace and prevent data loss during accidental interruptions, the script includes a signal trap

How to Trigger the Archive:
- While the script is running, press Ctrl+C at any time.
- The script will catch the signal, bundle any partially created files into a .tar.gz archive named attendance_tracker_{input}_archive , and delete the incomplete directory
