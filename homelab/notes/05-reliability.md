# Phase 5: Reliability and security

Not implemented yet. This is the list of what has to be true when it's done.

## TODO

- [ ] **SSH key-only authentication** (only after key login is confirmed working)
  - [ ] Drop-in at `/etc/ssh/sshd_config.d/10-hardening.conf`: `PasswordAuthentication no`, `PermitRootLogin no`
  - [ ] Validate with `sshd -t` before restarting
  - [ ] Keep a second SSH session open while testing
- [ ] **SMART monitoring**
  - [ ] Configure `smartd` (`/etc/smartd.conf`) with a short self-test daily and a long test weekly
  - [ ] Decide how alerts reach you. Email needs a mail relay; otherwise check `journalctl -u smartmontools`.
- [ ] **Restic backups**
  - [ ] Local repo on the separate backup disk (`/srv/backups/restic`)
  - [ ] Offsite repo, because a disk in the same box doesn't survive theft, fire, a power surge or ransomware. Candidates: S3 or Backblaze B2.
  - [ ] Repo password in a root-only file (`/etc/restic/password`, mode 600), with a copy stored somewhere **off** the NAS. Without it, the backups can't be read.
  - [ ] Decide what to back up (`/srv/storage`, plus `/srv/appdata` and `/opt/homelab` later)
  - [ ] Retention: e.g. `forget --keep-daily 7 --keep-weekly 4 --keep-monthly 6 --prune`
- [ ] **Backup timers**
  - [ ] systemd `.service` (oneshot) + `.timer` (nightly, `Persistent=true` so missed runs catch up)
  - [ ] The backup service also uses `RequiresMountsFor`, so it never runs against unmounted disks
  - [ ] Verify with `systemctl list-timers` and `journalctl -u <service>`
- [ ] **Test restoration** (the step that matters most)
  - [ ] Restore a folder to `/tmp/restore-test` and compare it with the original
  - [ ] Write down the restore steps here so they work under pressure
  - [ ] Schedule a periodic `restic check`

## Later

- Move these into the Ansible playbook once they work by hand
