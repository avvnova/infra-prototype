# Phase 2: Debian installation

## Bootable USB

1. Download the **Debian 13 amd64 netinst ISO** from debian.org.
2. Flash it with balenaEtcher, or from macOS:

   ```bash
   diskutil list                        # find the USB stick - be sure
   diskutil unmountDisk /dev/diskN
   sudo dd if=debian-13-amd64-netinst.iso of=/dev/rdiskN bs=4m
   diskutil eject /dev/diskN
   ```

   `dd` overwrites whatever `diskN` is. Triple-check it.

## Installer settings

**Physically disconnect the data drives** before installing, so they can't be chosen by mistake.

| Setting | Value |
|---------|-------|
| Hostname / domain | `nas` / `home.arpa` |
| Root password | Leave blank (disables root login; first user gets sudo) |
| User | your username (match `admin_user` in `../ansible/group_vars/nas.yml`) |
| Partitioning | Guided, entire boot disk, ext4 |
| Software | **SSH server** + **standard system utilities** only. No desktop. |

Connect over Ethernet and boot from the USB with F12.

## First login

```bash
ip -br addr       # interfaces and addresses
ip route          # default gateway
hostnamectl       # hostname, OS, kernel
hostname -I       # the IP to SSH to - note it
```

The baseline packages (curl, git, vim, htop, tmux, rsync, jq, tree, smartmontools, ufw, unattended-upgrades and so on) are installed by the Ansible playbook. The full list is in [`../ansible/group_vars/nas.yml`](../ansible/group_vars/nas.yml).

## SSH keys (from the Mac)

```bash
ssh-keygen -t ed25519          # skip if you already have a key
ssh-copy-id <user>@<nas-ip>
```

Add this to `~/.ssh/config`:

```
Host nas
    HostName <nas-ip>
    User <user>
    IdentityFile ~/.ssh/id_ed25519
```

Then `ssh nas` should work without a password. Password authentication gets turned off in Phase 5.

## Reserve the IP

Create a **DHCP reservation** in the router for the NAS's MAC address. Keep network config on the router rather than setting a static IP in Debian. Record it:

- NAS IP: ____
- MAC: ____

## Baseline packages

Run the playbook from the Mac. See [`../ansible/README.md`](../ansible/README.md).
