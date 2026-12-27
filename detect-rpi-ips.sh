#!/bin/bash

set -euo pipefail

# All OUI prefixes registered to Raspberry Pi (https://standards-oui.ieee.org/oui/oui.csv)
RPI_OUI_PATTERN="[[:space:]](b8:27:eb|dc:a6:32|e4:5f:01|d8:3a:dd|2c:cf:67|28:cd:c1|88:a2:9e|98:fe:54)"

echo "Looking for Raspberry Pi devices on local network..."

if ! command -v arp-scan &>/dev/null; then
    echo "Error: arp-scan is not installed. Run: sudo apt install arp-scan" >&2
    exit 1
fi

# arp-scan requires root/sudo
if [[ $EUID -ne 0 ]]; then
    echo "Warning: arp-scan may require sudo for accurate results." >&2
fi

if ! scan=$(arp-scan --localnet --ignoredups --plain); then
    echo "Error: arp-scan failed (see message above)." >&2
    exit 1
fi

# grep exits 1 when nothing matches, which is fine; anything higher is a real error
output=$(grep -Ei "$RPI_OUI_PATTERN" <<< "$scan") || [[ $? -eq 1 ]] || exit 1

if [[ -z "$output" ]]; then
    echo "No Raspberry Pi found."
    exit 0
fi

count=$(echo "$output" | wc -l)
echo ""
echo "Found $count Raspberry Pi device(s):"
echo "-----------------------------------"
echo "$output" | while IFS=$'\t' read -r ip mac desc; do
    echo "  IP : $ip"
    echo "  MAC: $mac"
    echo "  Desc: $desc"
    echo ""
done
