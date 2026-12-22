#!/usr/bin/env bash
# Syntax-checks every playbook against both inventories. Needs ansible and the
# community.windows / ansible.windows collections; runs nothing on any host.
set -euo pipefail
cd "$(dirname "$0")/.."
for inv in inventory/staging.ini inventory/production.ini; do
  for pb in playbooks/*.yml; do
    ansible-playbook --syntax-check -i "$inv" "$pb" >/dev/null
    echo "ok  $inv  $pb"
  done
done
