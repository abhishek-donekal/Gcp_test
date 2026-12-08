#!/usr/bin/env bash
# Final step — teardown and zero-cost proof (Playbook Step 10)
# Run only after snapshots/evidence are saved. This deletes the VM and firewall rules.
set -euo pipefail
ZONE="us-east1-b"

gcloud compute instances delete sas-host --zone="$ZONE" --quiet || true
gcloud compute firewall-rules delete sas-allow-ssh sas-allow-web --quiet || true

echo "VERIFY: gcloud compute instances list is empty."
echo "VERIFY: Console -> Billing -> Reports shows total cash charged = \$0 (credit only)."
echo "Keep the project itself until the credit window closes, then delete the project too."
