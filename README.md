#Attendance Tracker Project Factory:
This project is a Bash script that automatically creates a Student Attendance Tracker workspace, 
copies required files, updates configuration settings, and handles interruptions safely using SIGINT (Ctrl + C).

##Project Structure:
attendance_tracker_<name>/
├── attendance_checker.py
├── Helpers/
│   ├── assets.csv
│   └── config.json
└── reports/
    └── reports.log
    
###How to run:
chmod +x setup_project.sh
./setup_project.sh

####Features:
-Auto-creates project structure
-Copies required files
-Updates thresholds using sed
-Checks Python3 installation
-Handles Ctrl + C and creates a backup archive

## Video explanation
Here is the link to a brief explanation of how the script works: https://drive.google.com/file/d/1kZcRDB5gRn-PhItbAGSsgtrMJvqhcS7a/view?usp=sharing
