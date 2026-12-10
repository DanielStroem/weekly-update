#!/bin/bash

# Exits immediately on errors
set -euo pipefail

# Updates the log file with the output of the rest of the script
exec > /var/log/weekly-update.log 2>&1

echo "-- Weekly update started: $(date) --"

# Updates APT packages
apt-get update
apt-get upgrade -y

# Updates flatpak and snap packages
flatpak update -y
snap refresh
