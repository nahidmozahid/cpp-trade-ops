High-Resilience Trading Infrastructure:
Project Focus: Low-latency deployment, High-Availability (HA), and OS-level hardening for a C++ ITCH Engine.

Deployment Architecture:

```
1. CI/CD Pipeline: Automated via GitHub Actions using Self-Hosted Runners for maximum security and performance.

2. Service Lifecycle: Managed via hardened systemd units with custom OOMScoreAdjust to prevent kernel-level process termination.

3. Database Reliability: Optimized MongoDB I/O throughput to handle 30GB+ daily write volume while maintaining <40% system load.
```

Problems I Solved in this Architecture:
```
SIGSEGV & BSON Corruption: Diagnosed memory-leakage during network instability using coredumpctl and GDB.

OS Maintenance Outages: Configured unattended-upgrades amnesty lists to prevent daily 06:00 AM system-service restarts.

I/O Bottlenecks: Reduced "Disk Wait" by 60% through database cache-tuning and atomic binary installation.
```

🛠️ Key Technical Features:
```
Memory Resilience: Solved SIGSEGV and BSON corruption via smart-pointer ownership and thread-safe builders.

High Availability: Custom systemd lifecycle management with a 3-second auto-recovery window.

Performance Tuning: System Load optimization through MongoDB Bulk-Write operations, reducing Disk I/O pressure by 40%.

Automated CI/CD: Zero-downtime deployment using a self-hosted GitHub Runner and atomic binary installation.
```

📦 Deployment Guide:
```
Clone & Configure: git clone ...

Infrastructure: docker compose up -d (Launches Redis & MongoDB).

Harden Server: Run ./scripts/harden_server.sh to configure OS protections.

Connect Runner: Follow the instructions in scripts/setup_runner.sh to link your server to GitHub Actions.

Push to Main: Deployment happens automatically.

```

📂 Repository Structure (Infrastructure Only):

```
.
├── .github/workflows/
│   └── deploy.yml         # CI/CD Production Pipeline
├── scripts/
│   ├── setup_runner.sh    # Automated Github Runner install
│   ├── harden_server.sh   # OS & systemd configuration
│   └── mongo_health.sh    # MongoDB I/O & BSON health monitor
├── config/
│   ├── itch.service       # Hardened systemd unit file
│   └── mongod.conf        # Optimized MongoDB config for high I/O
└── README.md              

```
