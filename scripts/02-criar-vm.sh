#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

if [[ -f "${REPO_ROOT}/.env" ]]; then
  set -a
  # shellcheck disable=SC1091
  source "${REPO_ROOT}/.env"
  set +a
fi

RESOURCE_GROUP="${AZURE_RESOURCE_GROUP:-${RESOURCE_GROUP:-rg-vm-azure-lab}}"
LOCATION="${AZURE_LOCATION:-${LOCATION:-westeurope}}"
VM_NAME="${AZURE_VM_NAME:-${VM_NAME:-vm-lab-linux}}"
ADMIN_USERNAME="${AZURE_ADMIN_USERNAME:-${ADMIN_USERNAME:-azureuser}}"
VM_SIZE="${AZURE_VM_SIZE:-${VM_SIZE:-Standard_B1s}}"

account_id="$(az account show --query id -o tsv 2>/dev/null || true)"
tenant_id="$(az account show --query tenantId -o tsv 2>/dev/null || true)"
if [[ -z "${account_id}" || "${account_id}" == "${tenant_id}" ]]; then
  echo "Nenhuma subscricao Azure esta selecionada. Execute primeiro scripts/01-login-e-subscricao.sh" >&2
  exit 1
fi

mkdir -p "${HOME}/.ssh"
if [[ ! -f "${HOME}/.ssh/id_ed25519.pub" ]]; then
  echo "A gerar chave SSH em ${HOME}/.ssh/id_ed25519"
  ssh-keygen -t ed25519 -f "${HOME}/.ssh/id_ed25519" -N "" -C "vm-azure-lab"
fi

echo "A criar o grupo de recursos ${RESOURCE_GROUP} em ${LOCATION}..."
az group create --name "${RESOURCE_GROUP}" --location "${LOCATION}" --tags lab=vm-azure >/dev/null

echo "A criar a VM ${VM_NAME} (${VM_SIZE}, Ubuntu 24.04)..."
az vm create \
  --resource-group "${RESOURCE_GROUP}" \
  --name "${VM_NAME}" \
  --image Ubuntu2404 \
  --size "${VM_SIZE}" \
  --admin-username "${ADMIN_USERNAME}" \
  --ssh-key-values "${HOME}/.ssh/id_ed25519.pub" \
  --public-ip-sku Standard \
  --nsg-rule SSH \
  --tags lab=vm-azure \
  --output json

echo
echo "Quando terminar o laboratorio, execute scripts/04-limpar.sh para apagar o grupo de recursos."
