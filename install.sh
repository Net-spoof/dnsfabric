#!/usr/bin/env bash
# DNSFabric: guided WhiteDNS installer for fresh VPS installations.
set -Eeuo pipefail
umask 077

if [[ ${EUID} -ne 0 ]]; then
  printf 'ERROR: Run as root (e.g. sudo bash dnsfabric-install.sh).\n' >&2
  exit 1
fi

for cmd in python3; do
  command -v "$cmd" >/dev/null 2>&1 || {
    printf 'ERROR: Missing prerequisite: %s\n' "$cmd" >&2
    exit 1
  }
done

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
if [[ -f "$ROOT_DIR/installer.py" ]]; then
  exec python3 "$ROOT_DIR/installer.py" "$@"
fi

printf 'ERROR: installer.py not found next to install.sh.\n' >&2
printf 'Download the full DNSFabric release archive and run install.sh from inside it; remote code is never fetched or executed.\n' >&2
exit 1
