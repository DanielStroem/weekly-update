#!/bin/bash

# Exits immediately on errors, and updates the log file with the rest of the output
set -euo pipefail
exec > /var/log/weekly-update.log 2>&1

echo "-- Weekly update started: $(date) --"

# Updates APT packages
apt-get update
apt-get upgrade -y

# Updates flatpak and snap packages
flatpak update -y
snap refresh
