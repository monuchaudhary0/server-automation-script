#!/bin/bash

echo "🔧 Server Automation Script Running as User: $(whoami)"

# ✅ Create a user (only works on Linux with root)
username="monu"
echo "👤 Username to create: $username"
if [[ $EUID -ne 0 ]]; then
  echo "⚠️ Running as normal user, cannot create system users."
else
  if id "$username" &>/dev/null; then
    echo "⚠️ User already exists."
  else
    useradd -m "$username" && echo "✅ User created: $username"
  fi
fi

# ✅ Create directory
dirpath="/home/monu/dir"
mkdir -p "$dirpath" && echo "📁 Directory created or already exists: $dirpath"

# ✅ Restart service
service="apache2"
echo "🔁 Restarting service: $service"
if command -v systemctl &>/dev/null; then
  sudo systemctl restart "$service" && echo "✅ Service '$service' restarted." || echo "❌ Service not found or restart failed."
else
  echo "⚠️ systemctl not available. Skipping service restart."
fi

# ✅ Log actions
echo "[$(date)] - Script executed by $(whoami)" >> ./server_automation.log

