#!/usr/bin/env bash
# Step 2 — Firewall: your IP only (Playbook Step 2)
# Find your public IP first (curl ifconfig.me), then run with it below.
set -euo pipefail

MY_IP=""   # <-- fill in, e.g. 203.0.113.10/32

# SSH
gcloud compute firewall-rules create sas-allow-ssh \
  --direction=INGRESS --action=ALLOW \
  --rules=tcp:22 --source-ranges="$MY_IP" \
  --target-tags=sas-host

# SAS Studio / web services (adjust to the ports for your SAS release per the guide)
gcloud compute firewall-rules create sas-allow-web \
  --direction=INGRESS --action=ALLOW \
  --rules=tcp:80,tcp:443 --source-ranges="$MY_IP" \
  --target-tags=sas-host

echo "VERIFY: gcloud compute firewall-rules list shows both rules with your IP only."
