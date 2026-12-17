# Ansible: Phase 2 baseline

One playbook, no roles. Run it from the Mac after Debian is installed and `ssh nas` works.

## What `site.yml` does

1. Updates the package cache and upgrades everything (`apt dist-upgrade`)
2. Installs the baseline packages listed in `group_vars/nas.yml`
3. Sets the timezone
4. Turns on unattended security upgrades
5. Installs your SSH public key for the admin user
6. Tells you if a reboot is needed

It does **not** touch disks, Samba, the firewall or SSH settings. Those come in later phases, by hand first.

## Setup (once, on the Mac)

```bash
brew install ansible
cd homelab/ansible
ansible-galaxy collection install -r requirements.yml
cp inventory.example.ini inventory.ini    # set ansible_host and ansible_user
```

## Run

```bash
ansible nas -m ping                       # connectivity check
ansible-playbook site.yml --check --diff -K   # dry run; -K prompts for your sudo password
ansible-playbook site.yml -K
```

## Debian `unattended-upgrades` note

Debian's `unattended-upgrades` installs **security** updates by default. Its policy lives in `/etc/apt/apt.conf.d/50unattended-upgrades`, and this playbook leaves that file alone. Check activity with:

```bash
sudo unattended-upgrade --dry-run --debug
cat /var/log/unattended-upgrades/unattended-upgrades.log
```
