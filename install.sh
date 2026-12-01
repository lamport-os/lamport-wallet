#!/bin/bash
# Installs Lamport Wallet on Debian/Ubuntu-based Linux. Run: sudo ./install.sh
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root: sudo ./install.sh" >&2
  exit 1
fi

install -Dm755 bin/lamport-wallet /usr/local/bin/lamport-wallet
install -Dm755 bin/token          /usr/local/bin/token
install -Dm644 share/wallet.svg   /usr/share/lamport/icons/wallet.svg
install -Dm644 share/lamport-wallet.desktop /usr/share/applications/lamport-wallet.desktop

if ! command -v solana >/dev/null 2>&1; then
  echo
  echo "Lamport Wallet is installed, but it needs the Solana CLI."
  echo "Install it (as your normal user, not root) with:"
  echo '  sh -c "$(curl -sSfL https://release.anza.xyz/stable/install)"'
fi

echo "Done. Run 'lamport-wallet' in a terminal or open it from the app menu."
