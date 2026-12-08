#!/usr/bin/env bash
# Step 4 helper — stop/start the host between practice sessions.
# A stopped VM costs only disk; a running one burns the credit. Default to STOPPED.
# Usage: bash 04-stop-start.sh stop | start
set -euo pipefail
ZONE="us-east1-b"
case "${1:-}" in
  stop)  gcloud compute instances stop sas-host --zone="$ZONE" ;;
  start) gcloud compute instances start sas-host --zone="$ZONE" ;;
  *) echo "Usage: $0 stop|start"; exit 1 ;;
esac
gcloud compute instances list
