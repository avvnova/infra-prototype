# Homelab: Debian NAS

A NAS-first Debian 13 (Trixie) server on a Dell OptiPlex Tower, with room to add applications later.
Core file sharing stays independent of Docker or any other app layer.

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
| Everything else | See [`notes/06-future-ideas.md`](notes/06-future-ideas.md) | 6 |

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

The exact mount points depend on the disks (decided in Phase 1).

```
/srv/
├── storage/      # data disk: documents, photos, projects, ebooks, media, shared
├── appdata/      # app state, if/when apps are added (Phase 6)
└── backups/      # separate physical disk for local Restic repo
/opt/homelab/     # scripts and config that live on the server
```
