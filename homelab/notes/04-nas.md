# Phase 4: NAS configuration

Not implemented yet. This is the list of what has to be true when it's done.

## TODO

- [ ] **Install Samba.** Only `smbd` is needed. Disable `nmbd`, because NetBIOS discovery isn't needed.
- [ ] **Users and permissions**
  - [ ] Create a `nas-users` group and add each person to it
  - [ ] Give each person a Samba password (`smbpasswd -a <user>`). Samba keeps its own password database, separate from Linux logins.
  - [ ] Non-admin users get `/usr/sbin/nologin` as their shell, so they can use SMB but not SSH
- [ ] **Shares** in `/etc/samba/smb.conf`
  - [ ] SMB3 only (`server min protocol = SMB3`)
  - [ ] No guest access
  - [ ] Shares restricted to `@nas-users`, with group-friendly create and directory masks
  - [ ] macOS compatibility (`vfs objects = fruit streams_xattr`)
  - [ ] Validate with `testparm` before every restart
- [ ] **Don't write to the boot disk.** Make Samba depend on the data mount, so it won't start if `/srv/storage` isn't mounted:
  ```ini
  # /etc/systemd/system/smbd.service.d/require-storage.conf
  [Unit]
  RequiresMountsFor=/srv/storage
  ```
- [ ] **Firewall (UFW)**
  - [ ] Add the SSH allow rule **before** enabling UFW, to avoid locking yourself out
  - [ ] Default deny incoming
  - [ ] Allow from the LAN subnet only: 22/tcp (SSH), 445/tcp (SMB), 5353/udp (mDNS, so `nas.local` works)
- [ ] **Test access**
  - [ ] Mac: Finder -> Go -> Connect to Server -> `smb://nas.local/storage`
  - [ ] iPhone: Files -> ... -> Connect to Server -> `smb://<nas-ip>`
  - [ ] Windows (if any): `\\<nas-ip>\storage`
  - [ ] A file created by one user can be edited by another

## Later

- Move Samba and UFW config into the Ansible playbook once it works by hand
