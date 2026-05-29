# Azure Hub-Spoke Landing Zone — Terraform

> Production-style hub-and-spoke network topology on Microsoft Azure, fully provisioned with Terraform. Built to mirror the segmented, security-first network design used in real enterprise landing zones.

![Terraform](https://img.shields.io/badge/Terraform-1.x-844FBA?logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?logo=microsoftazure&logoColor=white)
![IaC](https://img.shields.io/badge/IaC-declarative-success)

---

## What this demonstrates

A centralized **hub** virtual network providing shared connectivity and security services, peered to isolated **spoke** networks for workloads — the standard pattern Azure recommends for scalable, governable cloud networking. Everything is declarative, version-controlled, and reproducible: `terraform apply` builds the whole environment; `terraform destroy` tears it down to zero cost.

This is not a "hello world" VM. It is a network-architecture project that combines:

- **Cloud networking** — VNets, subnets, hub-spoke peering, route control
- **Network security** — NSGs with explicit allow/deny rules, subnet isolation, optional centralized firewall and Bastion (no public IPs on workloads)
- **Infrastructure as Code** — modular, parameterized Terraform with remote-state-ready backend
- **Cost discipline** — expensive resources (Firewall, Bastion, VPN Gateway) are feature-flagged OFF by default, so the lab costs ~€0 at rest

## Architecture

```
                          ┌─────────────────────────────┐
                          │        HUB VNet              │
                          │        10.0.0.0/16           │
                          │                              │
                          │  ┌────────────────────────┐  │
                          │  │ AzureBastionSubnet      │  │
                          │  │ GatewaySubnet           │  │
                          │  │ AzureFirewallSubnet     │  │
                          │  │ snet-shared-services    │  │
                          │  └────────────────────────┘  │
                          └───────┬──────────────┬───────┘
                       peering    │              │   peering
                  ┌───────────────┘              └───────────────┐
                  ▼                                              ▼
      ┌───────────────────────┐                    ┌───────────────────────┐
      │     SPOKE: app        │                    │     SPOKE: data        │
      │     10.1.0.0/16       │                    │     10.2.0.0/16        │
      │  snet-app  (+ NSG)    │                    │  snet-data (+ NSG)     │
      └───────────────────────┘                    └───────────────────────┘
```

- Spokes are **not** peered to each other — east-west traffic between workloads is denied by design and must transit the hub.
- Each spoke subnet is protected by an NSG with least-privilege rules.
- The hub holds shared services and the (optional) security perimeter.

## Tech stack

| Layer            | Tooling                                  |
|------------------|------------------------------------------|
| IaC              | Terraform (azurerm provider)             |
| Cloud            | Microsoft Azure                          |
| State            | Local by default; Azure Storage backend ready (commented) |
| Auth             | Azure CLI (`az login`) / Service Principal |

## Repo layout

```
.
├── versions.tf            # Terraform + provider version pinning, backend block
├── variables.tf           # all inputs, with sane defaults and cost toggles
├── terraform.tfvars.example
├── main.tf                # resource group + locals (naming, tags)
├── hub.tf                 # hub VNet, subnets, optional Bastion / Firewall
├── spoke.tf               # spoke VNets, subnets, bidirectional peering
├── nsg.tf                 # network security groups + associations
├── outputs.tf             # useful outputs (IDs, names, addresses)
└── .gitignore
```

## How to deploy

```bash
az login
az account set --subscription "<your-subscription-id>"

cp terraform.tfvars.example terraform.tfvars   # then edit values

terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

Tear down when finished (important — avoids charges):

```bash
terraform destroy
```

## Cost note

By default this deploys **only free/near-free resources** (VNets, subnets, peering, and NSGs cost nothing at rest). The paid components — Azure Bastion (~€110/mo), Azure Firewall (~€800+/mo), VPN Gateway (~€100+/mo) — are gated behind variables that default to `false`. Enable them only for a short demo, capture your evidence, then disable or destroy. Treating cloud cost as a first-class design concern is itself part of the job.

## What I'd build next

This is project 1 of a deliberate progression (see `PORTFOLIO-ROADMAP.md`): a CI/CD pipeline that runs `terraform plan` on every pull request, then an AKS cluster deployed into a spoke, then a monitoring stack. Each layer adds a skill the market explicitly rewards.

---

*Built by Elvin — Senior infrastructure engineer (Windows/Linux, networking, security) transitioning into cloud platform engineering. Azure AZ-104 certified.*
