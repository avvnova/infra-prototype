#!/usr/bin/env bash
# Prints a hardware summary for planning the disk layout (Phase 1).
# Read-only: it changes nothing on the system.
#
# Usage (on the server):
#   sudo bash hardware-inventory.sh | tee hardware-$(date +%F).txt
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Run as root (dmidecode and smartctl need it): sudo bash $0" >&2
  exit 1
fi

section() { printf '\n=== %s ===\n' "$1"; }

section "System"
dmidecode -s system-manufacturer
dmidecode -s system-product-name
dmidecode -s chassis-type

section "CPU"
lscpu | grep -E 'Model name|^CPU\(s\):|Virtualization'

section "Memory"
free -h

section "Storage"
lsblk -o NAME,SIZE,MODEL,SERIAL,TRAN,ROTA,TYPE,FSTYPE,MOUNTPOINTS

section "Disk health (overall)"
if command -v smartctl >/dev/null; then
  for disk in $(lsblk -dn -o NAME,TYPE | awk '$2 == "disk" {print $1}'); do
    printf '%s: ' "/dev/$disk"
    smartctl -H "/dev/$disk" | grep -iE 'overall-health|SMART Health Status' || echo "no SMART data"
  done
else
  echo "smartctl not installed (apt install smartmontools)"
fi

section "Network"
ip -br addr
ip route | grep default || true
