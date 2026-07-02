# Azure CAF Landing Zone with Governance

Enterprise-grade implementation of Microsoft's Cloud Adoption Framework (CAF) landing zone pattern: management group hierarchy, policy definitions for compliance and cost control, Azure landing zone baseline with governance guardrails. This is what I'm studying toward as a senior engineer — not just "run the infrastructure," but "design it for scale, governance, and regulatory compliance."

## Architecture

```
Root Management Group
    │
    ├── Platform (platform team owns shared services)
    │   ├── Connectivity (networking, firewall, VPN)
    │   └── Identity (Entra ID governance)
    │
    └── Landing Zones (application workloads)
        ├── Corp (corporate workloads, higher compliance)
        └── Online (internet-facing apps, relaxed rules)
```

## What this deploys

- **Management Group hierarchy** (Root → Platform → Landing Zones)
- **Azure Policies** (built-in + custom):
  - Enforce tags (owner, environment, cost-center)
  - Restrict resource types by landing zone
  - Enforce encryption, TLS 1.2 minimum
  - Restrict regions to approved list
  - Require resource naming conventions
- **Policy Initiative** bundling related policies
- **Role-based access** at each management group level
- **Budget alerts** for cost control
- **Log Analytics** workspace for centralized audit logs

## Repo structure

```
.
├── main.tf                             # Root management group
├── management_groups.tf                # MG hierarchy
├── policies/
│   ├── policy-enforce-tags.json
│   ├── policy-require-encryption.json
│   └── policy-restrict-regions.json
├── variables.tf
└── outputs.tf
```

## How to run

```bash
# Warning: This modifies your tenant's management group structure
# Use only in a dedicated CAF/landing zone tenant, not production yet

terraform init
terraform plan
terraform apply
```

## Why I built this

The gap between "managing a few VMs/subscriptions" (my day-to-day) and "designing a foundation that scales to 100+ subscriptions with compliance built-in" (the senior/architect level) is governance-as-code. This project forces me to think in policies, management group scopes, and guardrails rather than just infrastructure.

## What I'd add next

- Terraform module for repeatable spoke subscription creation
- Azure Policy exemptions framework (for exceptions with audit trail)
- Integration with Azure Cost Management + Advisor for recommendations
- Network connectivity patterns tied to landing zone tier

## Skills demonstrated

`Azure governance` · `Azure Policy` · `Management groups` · `CAF patterns` · `Compliance-as-code` · `Terraform`
