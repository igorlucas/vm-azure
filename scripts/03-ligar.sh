#!/usr/bin/env bash
set -euo pipefail

RESOURCE_GROUP="${RESOURCE_GROUP:-rg-vm-azure-lab}"
VM_NAME="${VM_NAME:-vm-lab-linux}"
ADMIN_USERNAME="${ADMIN_USERNAME:-azureuser}"

ip="$(az vm show --show-details --resource-group "${RESOURCE_GROUP}" --name "${VM_NAME}" --query publicIps -o tsv)"
if [[ -z "${ip}" ]]; then
  echo "Nao foi encontrado IP publico para ${VM_NAME} em ${RESOURCE_GROUP}." >&2
  exit 1
fi

echo "A ligar a ${ADMIN_USERNAME}@${ip} ..."
ssh "${ADMIN_USERNAME}@${ip}"
