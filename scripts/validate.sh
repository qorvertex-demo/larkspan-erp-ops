#!/usr/bin/env bash
# Syntax-checks every playbook against both inventories. Needs ansible; installs
# the collections in requirements.yml (the cloud team's larkspan.platform among
# them) into .galaxy/ first. Runs nothing on any host.
set -euo pipefail
cd "$(dirname "$0")/.."
ansible-galaxy collection install -r requirements.yml -p .galaxy/collections >/dev/null
export ANSIBLE_COLLECTIONS_PATH=".galaxy/collections"
for inv in inventory/staging.ini inventory/production.ini; do
  for pb in playbooks/*.yml; do
    ansible-playbook --syntax-check -i "$inv" "$pb" >/dev/null
    echo "ok  $inv  $pb"
  done
done
