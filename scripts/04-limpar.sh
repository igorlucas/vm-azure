#!/usr/bin/env bash
set -euo pipefail

RESOURCE_GROUP="${RESOURCE_GROUP:-rg-vm-azure-lab}"

if [[ "$(az group exists --name "${RESOURCE_GROUP}")" != "true" ]]; then
  echo "O grupo ${RESOURCE_GROUP} ja nao existe."
  exit 0
fi

echo "A apagar o grupo de recursos ${RESOURCE_GROUP}. Esta acao e irreversivel."
az group delete --name "${RESOURCE_GROUP}" --yes --no-wait
echo "Pedido de eliminacao enviado. Confirme com: az group exists --name ${RESOURCE_GROUP}"
