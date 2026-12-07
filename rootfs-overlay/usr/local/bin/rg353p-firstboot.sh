#!/usr/bin/env bash
set -euo pipefail

# Expand Partition 2 (ROOTFS) to fill entire TF1 microSD card
ROOT_PART=$(findmnt -n -o SOURCE /)
if [[ "$ROOT_PART" =~ ^(/dev/mmcblk[0-9]+)p([0-9]+)$ ]]; then
  DISK="${BASH_REMATCH[1]}"
  PART_NUM="${BASH_REMATCH[2]}"
  parted -s "$DISK" resizepart "$PART_NUM" 100% || true
  resize2fs "$ROOT_PART" || true
fi

# Regenerate unique SSH host keys
rm -f /etc/ssh/ssh_host_*
dpkg-reconfigure -f noninteractive openssh-server || true

# Optional: Auto-connect Wi-Fi if user placed SSID/PASS in /boot/wifi.txt (line 1 = SSID, line 2 = PASSWORD)
if [ -f /boot/wifi.txt ]; then
  SSID=$(sed -n '1p' /boot/wifi.txt | tr -d '\r\n')
  PASS=$(sed -n '2p' /boot/wifi.txt | tr -d '\r\n')
  if [ -n "$SSID" ]; then
    nmcli connection add type wifi ifname wlan0 con-name "user-wifi" ssid "$SSID" wifi-sec.key-mgmt wpa-psk wifi-sec.psk "$PASS" || true
  fi
fi

systemctl disable rg353p-firstboot.service
