#!/usr/bin/env bash
# Step 1 — GCP project, APIs, and budget guardrails (Playbook Step 1)
# Edit the variables, then run: bash 01-project-and-budget.sh
set -euo pipefail

PROJECT_ID="sas-practice-$(date +%Y%m%d)"
BILLING_ACCOUNT=""   # <-- fill in: gcloud billing accounts list
REGION="us-east1"
ZONE="us-east1-b"

gcloud projects create "$PROJECT_ID"
gcloud billing projects link "$PROJECT_ID" --billing-account="$BILLING_ACCOUNT"
gcloud config set project "$PROJECT_ID"

# APIs the deployment needs
gcloud services enable compute.googleapis.com cloudbilling.googleapis.com

# Budget alerts so the free credit is never silently burned.
# (Budget creation needs a billing account id and a pub/sub-free simple amount budget;
#  if this command fails on your account type, create the same budget in the Console:
#  Billing -> Budgets & alerts -> thresholds 10 / 50 / 100 / 200 USD.)
gcloud billing budgets create \
  --billing-account="$BILLING_ACCOUNT" \
  --display-name="SAS practice guardrail" \
  --budget-amount=300USD \
  --threshold-rule=percent=0.03 \
  --threshold-rule=percent=0.17 \
  --threshold-rule=percent=0.33 \
  --threshold-rule=percent=0.67 \
  || echo "Create the budget in the Console instead: Billing -> Budgets & alerts"

echo "VERIFY: gcloud config get-value project  -> $PROJECT_ID"
echo "VERIFY: Console -> Billing shows the \$300 free credit applied to this project."
