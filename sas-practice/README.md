# SAS GCP Deployment Practice

Hands-on practice deployment of SAS (host + client) on Google Cloud Platform,
run at **zero cash cost** inside the $300 GCP free credit, inside a one-month window.

## Companion documents
- **SAS Practice Deployment Plan** (30 pp.) — the full rookie-to-expert guide: what SAS is,
  how it works, SAS 9.4 vs Viya, upgrades, and the month plan.
- **SAS Deployment Playbook** (15 pp.) — deployment steps only, with prerequisites first.

Both PDFs live in the project owner's personal email (sent Dec 8, 2026).

## Status
- [ ] License confirmed for practice use (asked Nadia Pavon, QLX, Dec 8, 2026 — awaiting reply)
- [ ] License file received (NEVER commit it — see .gitignore)
- [ ] GCP project created and billing alerts set
- [ ] Host VM built
- [ ] SAS installed and licensed
- [ ] Client connected (SAS Studio / Enterprise Guide)
- [ ] Validation pack passed (10 tests)
- [ ] Snapshots taken
- [ ] Teardown done, $0 cash confirmed

## Layout
- `docs/prerequisites-checklist.md` — everything to have in hand before Step 1
- `scripts/` — the gcloud steps from the playbook, in order:
  1. `01-project-and-budget.sh` — project, APIs, budget alerts
  2. `02-network-and-firewall.sh` — VPC firewall, your IP only
  3. `03-create-vm.sh` — the SAS host VM (8 vCPU / 32 GB, 200 GB SSD)
  4. `04-stop-start.sh` — stop the VM between sessions (this is what keeps it free)
  5. `99-teardown.sh` — delete everything and prove $0 cash

## Rules of the run
- Machines are STOPPED whenever a practice session is not actively running.
- No license files, keys, or credentials in this repo. Ever.
- Every step ends with a Verify check from the playbook before moving on.
