#!/usr/bin/env bash
set -euo pipefail
if [[ "${EUID}" -ne 0 ]]; then
    exec sudo bash "$0" "$@"
fi
CHANNEL="${1:-auto}"
if [[ "$CHANNEL" == "auto" ]]; then
    if grep -qi "beta" /etc/os-release 2>/dev/null; then
        CHANNEL="beta"
    else
        CHANNEL="stable"
    fi
fi
echo "==> Detected RealmOS update channel: $CHANNEL"
install -d -m 0755 /usr/share/keyrings
curl -fsSL https://realm-os-official.github.io/realmos-website/apt/realmos-archive-keyring.gpg \
    -o /usr/share/keyrings/realmos-archive-keyring.gpg
cat > /etc/apt/sources.list.d/realmos.list <<LIST
deb [arch=amd64 signed-by=/usr/share/keyrings/realmos-archive-keyring.gpg] https://realm-os-official.github.io/realmos-website/apt ${CHANNEL} main
LIST
apt-get update
echo "RealmOS $CHANNEL APT repository added! Run: sudo apt install -y realmos-appearance realm-system-suite"
