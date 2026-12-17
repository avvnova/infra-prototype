# Homelab: Debian NAS

A NAS-first Debian 13 (Trixie) server on a Dell OptiPlex Tower, with room to add applications later.
This is a plain Linux server managed declaratively, not a dedicated NAS OS such as OpenMediaVault, so the configuration stays fully under my control.

## Target architecture

```
            Mac / phone / other clients (LAN)
                         │
                SMB3 · SSH · (Cockpit)
                         │
┌────────────────────────┴───────────────────────────┐
│ Debian 13 (bare metal, Dell OptiPlex Tower)        │
│                                                    │
│  Core NAS (no dependency on Docker or apps)        │
│    Samba ── /srv/storage  (data disk, ext4)        │
│    UFW · OpenSSH · smartd · unattended-upgrades    │
│    Restic + systemd timers ──┬─ /srv/backups       │
│                              │  (separate disk)    │
│                              └─ offsite repo       │
│                                                    │
│  Application layer (optional, Phase 6)             │
│    Docker Compose ── /srv/appdata/<app>            │
└────────────────────────────────────────────────────┘
```

Core file sharing stays independent of Docker or any other app layer. If the app layer breaks, the NAS keeps working.

## Stack

| Component | Technology | Phase |
|-----------|------------|-------|
| OS | Debian 13 (Trixie), minimal, headless | 2 |
| Remote admin | OpenSSH (key auth) | 2 |
| Baseline config | Ansible (`ansible/site.yml`) | 2 |
| Filesystem | ext4 | 3 |
| File sharing | Samba / SMB3 | 4 |
| Firewall | UFW | 4 |
| Disk monitoring | smartmontools | 5 |
| Backups | Restic | 5 |
| Scheduling | systemd timers | 5 |
| Application hosting | Docker Compose | 6 |
| Web administration (optional) | Cockpit | 6 |
| Configuration management | Ansible + Git (expanding beyond the Phase 2 baseline) | 6 |
| Local DNS | Router DNS or Pi-hole | 6 |
| Observability | Prometheus + Grafana | 6 |

Everything here is free and open source.

## Roadmap

Check items off only when they're actually done. Record what happened in [`notes/lab-log.md`](notes/lab-log.md).

**Phase 1: Hardware preparation** ([notes](notes/01-hardware.md))
- [ ] Inventory existing hardware
- [ ] Determine disk layout
- [ ] Back up existing files
- [ ] Prepare BIOS

**Phase 2: Debian installation** ([notes](notes/02-debian-install.md), [playbook](ansible/))
- [ ] Create bootable USB
- [ ] Install minimal Debian
- [ ] Configure SSH
- [ ] Reserve LAN IP
- [ ] Update packages (run `ansible/site.yml`)

**Phase 3: Storage configuration** ([notes](notes/03-storage.md))
- [ ] Check disk health
- [ ] Create data filesystem
- [ ] Configure persistent mounts
- [ ] Create storage directories

**Phase 4: NAS configuration** ([notes](notes/04-nas.md))
- [ ] Install Samba
- [ ] Configure users and permissions
- [ ] Configure SMB shares
- [ ] Configure firewall
- [ ] Test computer and phone access

**Phase 5: Reliability and security** ([notes](notes/05-reliability.md))
- [ ] Configure SSH key-only authentication
- [ ] Configure SMART monitoring
- [ ] Configure Restic backups
- [ ] Schedule backup timers
- [ ] Test backup restoration

**Phase 6: Optional expansion** ([ideas](notes/06-future-ideas.md))
- [ ] Install Docker Compose
- [ ] Install Cockpit
- [ ] Configure local DNS
- [ ] Introduce Ansible beyond the baseline
- [ ] Deploy additional applications

## Layout

```
homelab/
├── README.md                    # this file
├── scripts/
│   └── hardware-inventory.sh    # Phase 1: dump CPU/RAM/disk/NIC info
├── ansible/                     # Phase 2: baseline playbook
└── notes/                       # one file per phase + lab log
```

## Target filesystem layout on the server

This keeps user data, app data, infrastructure config and backups clearly separated. The exact mount points and filesystems depend on the disks (decided in Phase 1).

```
/
├── etc/
│   └── samba/
│       └── smb.conf
├── srv/
│   ├── storage/             # dedicated data disk
│   │   ├── documents/
│   │   ├── photos/
│   │   ├── projects/
│   │   ├── ebooks/
│   │   ├── media/
│   │   └── shared/
│   ├── appdata/             # Phase 6 app state
│   │   ├── immich/
│   │   ├── jellyfin/
│   │   └── monitoring/
│   └── backups/             # separate physical disk
└── opt/
    └── homelab/
        ├── compose/
        ├── scripts/
        └── ansible/
```

Samba will be configured to depend on `/srv/storage` being mounted, so it can never write to the boot disk if the data drive fails to mount (see [`notes/04-nas.md`](notes/04-nas.md)).
