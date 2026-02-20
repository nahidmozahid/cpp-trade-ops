#!/bin/bash
# setup_runner.sh - Automated GitHub Actions Runner Setup

TOKEN="YOUR_GITHUB_RUNNER_TOKEN"
REPO_URL="https://github.com/your-username/your-repo"

# 1. Download runner
mkdir actions-runner && cd actions-runner
curl -o actions-runner-linux-x64-2.311.0.tar.gz -L https://github.com/actions/runner/releases/download/v2.311.0/actions-runner-linux-x64-2.311.0.tar.gz

# 2. Extract and Configure
tar xzf ./actions-runner-linux-x64-2.311.0.tar.gz
./config.sh --url $REPO_URL --token $TOKEN --unattended

# 3. Install as a system service so it survives reboots
sudo ./svc.sh install
sudo ./svc.sh start

echo "Runner is now Active and Persistent."
