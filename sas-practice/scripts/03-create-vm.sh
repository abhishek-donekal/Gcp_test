#!/usr/bin/env bash
# Step 3 — The SAS host VM (Playbook Step 3)
# Single-host practice build: 8 vCPU / 32 GB RAM, 200 GB SSD.
# STOP the VM whenever you are not practicing (script 04) — that is what keeps this free.
set -euo pipefail

ZONE="us-east1-b"
# OS image: use a release supported by your SAS version (check the guide for your release).
IMAGE_FAMILY="rocky-linux-9"
IMAGE_PROJECT="rocky-linux-cloud"

gcloud compute instances create sas-host \
  --zone="$ZONE" \
  --machine-type=e2-standard-8 \
  --image-family="$IMAGE_FAMILY" --image-project="$IMAGE_PROJECT" \
  --boot-disk-size=200GB --boot-disk-type=pd-ssd \
  --tags=sas-host

echo "VERIFY: gcloud compute instances list shows sas-host RUNNING."
echo "NEXT: OS preparation from the playbook, then upload the SAS depot and install."
