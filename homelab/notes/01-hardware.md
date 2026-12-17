# Phase 1: Hardware preparation

## Inventory

Run [`../scripts/hardware-inventory.sh`](../scripts/hardware-inventory.sh) once Debian is installed, or from a Debian live USB beforehand. Paste the results here.

| Item | Value |
|------|-------|
| Model | Dell OptiPlex ____ **Tower** (check the label on the chassis) |
| CPU | |
| RAM | |
| Boot disk | |
| Other disks | |
| NIC | |
| Free 3.5" / 2.5" bays | (open the case and count) |
| Free SATA ports | (count on the motherboard) |

The Tower form factor is the right choice for a NAS. It usually has room for more than one 3.5" drive, but the number of bays and SATA ports varies by generation, so count them rather than assume.

## Disk layout options

Decide once the inventory is done. Don't buy disks until then.

| Option | Disks | Pros | Cons |
|--------|-------|------|------|
| **A (preferred)** | boot SSD + data HDD + backup HDD | Simple; local backup on separate hardware | Needs 2 data bays |
| B | boot SSD + 2 HDDs in RAID1 (mdadm) | Survives one disk failure with no downtime | RAID is not a backup; still need backups elsewhere |
| C | boot SSD + data HDD | Cheapest | No local backup disk; offsite only |

Decision: ____

## Back up existing files

- [ ] Copy anything that matters off **every** disk that will be wiped
- [ ] Verify the copy opens on another machine

## BIOS (F2 at the Dell logo, F12 for the boot menu)

| Setting | Value |
|---------|-------|
| Boot mode | UEFI |
| SATA operation | AHCI |
| Integrated NIC | Enabled |
| USB boot | Enabled |
| AC recovery | Power On |
| Intel VT-x / VT-d | Enabled (harmless now, useful later) |
| Wake-on-LAN | Optional |

Update the BIOS to the latest Dell release before installing the OS.
