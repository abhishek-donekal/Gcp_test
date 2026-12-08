# Prerequisites — tick off before Step 1

## Accounts and money
- [ ] GCP account active with the $300 free credit showing in Billing
- [ ] Billing alerts planned ($10 / $50 / $100 / $200 thresholds — set in script 01)
- [ ] Calendar reminder: credit expiry date (about one month out)

## License (the gate — nothing starts without this)
- [ ] Written confirmation the employer/partner license permits practice use
- [ ] License file received (keep it OUT of this repo — see .gitignore)
- [ ] Product confirmed: SAS 9.4 / SAS Viya / SAS Analytics Pro
- [ ] Software depot / installer access confirmed

## Local tools
- [ ] gcloud CLI installed and `gcloud auth login` done
- [ ] SSH client available
- [ ] Browser for GCP Console and SAS Studio

## Host sizing (from the playbook)
- [ ] Machine: 8 vCPU / 32 GB RAM, 200 GB SSD (single-host practice build)
- [ ] OS image chosen (per the SAS release's supported list — check the guide)

## Client
- [ ] Client machine ready for SAS Studio (browser) and/or Enterprise Guide
- [ ] SAS Studio URL/port noted once the host is up

## Network
- [ ] Your public IP address noted (firewall opens to your IP only)
- [ ] Ports list from the playbook reviewed (SSH + SAS services for your release)

## GCP permissions
- [ ] Project Owner (or equivalent) on the new project
- [ ] APIs to enable: Compute Engine, Cloud Billing (script 01 does this)
