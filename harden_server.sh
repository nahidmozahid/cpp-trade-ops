#!/bin/bash
# harden_server.sh - Solves SIGSEGV & OS Maintenance interference

# A. Add ITCH to the 'Amnesty List' to stop OS updates from killing it
APT_CONF="/etc/apt/apt.conf.d/50unattended-upgrades"
sudo sed -i '/Unattended-Upgrade::Service-StopList {/a \    "itch.service";\n    "docker.service";' $APT_CONF

# B. Deploy the High-Availability Systemd Unit (This is an example files, the real files include some more informations)
sudo tee /etc/systemd/system/itch.service <<EOF
[Unit]
Description=Resilient ITCH Trading Engine
After=network.target itch-mongodb.service

[Service]
ExecStart=/usr/local/bin/itch
Restart=always
RestartSec=3s          # Safety window for network recovery
OOMScoreAdjust=-1000   # Protect from Linux Out-Of-Memory killer
Nice=-10               # Higher CPU priority for low latency

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
