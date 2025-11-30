This project is created as a part of the CSFCP Capstone (ETCCCP105) course.
The objective is to design a simple system that helps track job applications including:

Company Name

Role

Application Date

Status

Interview Date

Notes


The project uses Linux commands, Bash scripting, and file organization to practice automation and project structure management.


---

🧠 Features

✔ Add new job entries
✔ Update job status
✔ Store all application information in .csv format
✔ Export file for backups
✔ Organized project structure using automation script


---

🗂 Project Structure

career_tracker/
│
├── scripts/
│   └── setup_and_log.sh     # Automation script
│
├── data/
│   └── applications.csv     # Stores job application details
│   └── applications_backup.csv (optional)
│
└── docs/
    └── flowchart.png        # Flowchart of system design (added later)
    └── report.pdf           # Final assignment document


---

🧾 Bash Script (setup_and_log.sh)

This script:

Creates required folders

Initializes the CSV file

Configures file permissions

Logs system uptime


To run the script:

chmod +x ~/career_tracker/scripts/setup_and_log.sh
bash ~/career_tracker/scripts/setup_and_log.sh


---

🖥️ Linux Commands Used

Purpose	Command

Show current folder	pwd
List files	ls -la
Create folders	mkdir -p career_tracker/...
Create CSV	touch applications.csv
Write header	echo ... > file.csv
Change permissions	chmod 600 / 700
Backup file	cp file1 file2
Search inside file	grep -i "Google" file.csv
Check uptime	uptime



---

📊 Flowchart

The flowchart explains the program logic for adding, updating, listing, deleting, and exporting applications.
