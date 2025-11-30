#!/bin/bash
# setup_and_log.sh
# Creates career folder structure, initializes CSV, logs uptime

BASE_DIR="$HOME/career_tracker"
SCRIPTS_DIR="$BASE_DIR/scripts"
DATA_DIR="$BASE_DIR/data"
DOCS_DIR="$BASE_DIR/docs"
LOG_FILE="$BASE_DIR/setup_log.txt"
CSV_FILE="$DATA_DIR/applications.csv"

mkdir -p "$SCRIPTS_DIR" "$DATA_DIR" "$DOCS_DIR"

# Initialize CSV if not exists
if [ ! -f "$CSV_FILE" ]; then
  echo "id,company,role,applied_date,status,interview_date,notes" > "$CSV_FILE"
  echo "$(date +"%Y-%m-%d %H:%M:%S") - Created $CSV_FILE" >> "$LOG_FILE"
else
  echo "$(date +"%Y-%m-%d %H:%M:%S") - $CSV_FILE already exists" >> "$LOG_FILE"
fi

# Set permissions
chmod 700 "$SCRIPTS_DIR"
chmod 600 "$CSV_FILE"

# Log system uptime
echo "$(date +"%Y-%m-%d %H:%M:%S") - Uptime: $(uptime -p)" >> "$LOG_FILE"

# Print status to user
echo "Setup complete. Directories created at $BASE_DIR"
echo "Log written to $LOG_FILE"