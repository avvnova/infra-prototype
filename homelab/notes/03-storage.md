# Phase 3: Storage configuration

Manual on purpose. Formatting is destructive, so it's done by hand with eyes on every command.
`sdX` below is a placeholder. **Identify the disk by model and serial with `lsblk` first.**

## Check disk health

```bash
lsblk -o NAME,SIZE,MODEL,SERIAL,TYPE,FSTYPE,MOUNTPOINTS
sudo smartctl -H /dev/sdX          # quick verdict
sudo smartctl -a /dev/sdX          # full report: check reallocated/pending sectors
sudo smartctl -t long /dev/sdX     # long self-test for used disks (takes hours)
```

## Create the data filesystem

```bash
# DESTRUCTIVE: erases everything on /dev/sdX
sudo wipefs -a /dev/sdX
sudo parted -s /dev/sdX mklabel gpt mkpart storage ext4 0% 100%
sudo mkfs.ext4 -L storage /dev/sdX1
sudo blkid /dev/sdX1               # copy the UUID
```

## Persistent mount

Always mount by UUID, because `sdX` names can change between boots.

```bash
sudo mkdir -p /srv/storage
```

Add this to `/etc/fstab`:

```
UUID=<uuid>  /srv/storage  ext4  defaults,nofail  0  2
```

`nofail` lets the machine still boot if the disk dies.

```bash
sudo systemctl daemon-reload
sudo mount -a
findmnt /srv/storage               # confirm it's the data disk, not the boot disk
```

## Storage directories

```bash
sudo mkdir -p /srv/storage/{documents,photos,projects,ebooks,media,shared}
```

## TODO (still needs doing)

- [ ] Run a long SMART test on every disk before trusting it with data
- [ ] Repeat the steps above for the backup disk at `/srv/backups` (Option A)
- [ ] Decide ownership and permissions: a shared group (e.g. `nas-users`) with setgid directories (`chmod 2770`) so new files inherit the group
- [ ] Reboot and confirm both disks come back mounted
- [ ] Test what happens when a disk is unplugged: the system should boot, and nothing should write into the empty `/srv/storage` directory on the boot disk (Phase 4 guards against this for Samba)
- [ ] Later: move these steps into Ansible (mounting only; never automate `mkfs`)
