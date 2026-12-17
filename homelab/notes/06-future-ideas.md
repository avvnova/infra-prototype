# Phase 6: Future ideas

Only after Phases 1-5 are done and backups have been restore-tested. These are ideas, not commitments.

## Application layer

- **Docker Compose** for apps, with one directory per app under `/opt/homelab/compose/` and app state in `/srv/appdata/<app>`.
  - **Gotcha:** Docker-published ports bypass UFW, because Docker writes its own iptables rules. Bind ports explicitly (`"<nas-ip>:8080:8080"`), or set `"ip": "127.0.0.1"` in `/etc/docker/daemon.json` and expose apps through a reverse proxy.
  - Pin image versions; avoid `latest`.
- **Apps to consider:** Immich (photos), Jellyfin (media), Paperless-ngx (documents).

## Administration

- **Cockpit** gives a lightweight web UI without taking over system configuration the way OpenMediaVault does. It covers metrics, storage, networking, systemd services, logs, package updates and a browser terminal.
  ```bash
  sudo apt install cockpit
  sudo systemctl enable --now cockpit.socket
  # then browse to https://<nas-ip>:9090
  ```
  Restrict it to the LAN: allow 9090/tcp from the LAN subnet only in UFW.
- **Local DNS:** router DNS first, then Pi-hole or AdGuard Home if it's worth it.

## Automation

- Grow `ansible/site.yml` into roles (base, ssh, firewall, storage, samba, restic) as each phase becomes stable.
- Store the Restic password and Samba passwords with Ansible Vault.
- Terraform an offsite backup bucket (S3, private, versioned, with a scoped IAM user) for Restic, reusing the module conventions in `../../modules`.

## Observability

- node_exporter + Prometheus + Grafana for disk space, SMART stats, CPU and temperatures.
- Alert on: disk nearly full, SMART failures, a backup that hasn't succeeded in 48 hours.

## Storage upgrades

- Consider ZFS or mdadm RAID1 if uptime starts to matter. RAID still isn't a backup.
- Consider a UPS with NUT for clean shutdowns during power cuts.
