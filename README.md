# infra-prototype

Personal learning repo for infrastructure as code and a home NAS.

> **What this is:** my own reference and practice space: boilerplate, notes, and small working starting points that I build on by hand.
>
> **What this is not:** a production system, a portfolio piece, or a record of infrastructure that's already running. Something counts as done only when the checklist or lab log says so.

## Overview: what we're going to implement

### 1. Reusable Terraform modules (AWS)

Small, single-purpose modules with typed inputs, stable outputs, and semver releases. An example root module consumes them the way another team would.

| Module | Provisions | Status |
|--------|------------|--------|
| [`modules/dns-zone`](modules/dns-zone) | Route 53 hosted zone | Written, not applied |
| [`modules/static-site`](modules/static-site) | S3 static website + Route 53 alias record | Written, not applied |
| [`modules/rds-postgres`](modules/rds-postgres) | Private RDS PostgreSQL, password in Secrets Manager | Written, not applied |
| [`examples/personal-site`](examples/personal-site) | Composes the three modules | Written, not applied |

**Goal:** apply the example against a real domain, serve a page, then practice versioning by tagging `v0.1.0`, shipping a backward-compatible `v0.2.0`, and shipping a breaking `v1.0.0` with a `moved {}` block.

### 2. Debian home NAS ([`homelab/`](homelab))

A NAS-first Debian 13 server on a Dell OptiPlex Tower. File sharing comes first; apps are optional and come last.

| Phase | Scope | What's in the repo |
|-------|-------|--------------------|
| 1. Hardware | Inventory, disk layout, BIOS | Notes + `hardware-inventory.sh` |
| 2. Debian install | USB, installer, SSH keys, DHCP reservation, baseline | Notes + Ansible `site.yml` |
| 3. Storage | Disk health, ext4, mount by UUID, directories | Notes with manual commands + TODOs |
| 4. NAS | Samba/SMB3, users, shares, UFW, client testing | TODO checklist |
| 5. Reliability | SSH key-only, SMART, Restic (local + offsite), timers, restore test | TODO checklist |
| 6. Expansion | Docker, Cockpit, DNS, monitoring, apps | Ideas file only |

**Approach:** do each phase by hand first and understand it. Move it into Ansible only once it works.

## Layout

```
infra-prototype/
├── modules/                # Terraform modules (AWS)
├── examples/
│   └── personal-site/      # root module consuming the modules
├── homelab/                # Debian NAS: notes, scripts, Ansible
├── .github/workflows/      # reusable terraform-validate workflow + CI caller
├── CHANGELOG.md            # module versions (semver)
└── Makefile                # fmt / validate / ansible-check
```

## Prerequisites

| Tool | Used for | Install (macOS) |
|------|----------|-----------------|
| Terraform >= 1.5 | `modules/`, `examples/` | `brew tap hashicorp/tap && brew install hashicorp/tap/terraform` |
| AWS CLI v2 | credentials, `s3 sync` | `brew install awscli` |
| Ansible | `homelab/ansible` | `brew install ansible` |

## Checks

```bash
make fmt-check       # terraform fmt
make validate        # terraform init (no backend) + validate for each dir
make ansible-check   # playbook syntax check
make check           # all of the above
```

## Module conventions

- **One concern per module,** with `versions.tf`, `variables.tf`, `main.tf`, `outputs.tf` and `README.md` in each
- **Typed inputs with validation,** so mistakes fail at `plan`
- **Safe defaults,** such as deletion protection and nothing public unless that's the point
- **Outputs are the interface.** Consumers never reach into resource internals.
- **Semver.** A breaking change to an input, output or resource address means a major bump. See [`CHANGELOG.md`](CHANGELOG.md).

## Cost guardrails (AWS)

- Route 53 hosted zone: about $0.50/month, even when idle
- S3 static site: cents per month
- RDS `db.t4g.micro`: billed hourly while it runs. Keep `enable_database = false` unless you're actively using it.
- Run `terraform destroy` on the example when you're done
