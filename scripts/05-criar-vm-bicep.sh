#!/usr/bin/env bash
set -euo pipefail

RESOURCE_GROUP="${RESOURCE_GROUP:-rg-vm-azure-lab}"
LOCATION="${LOCATION:-westeurope}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

account_id="$(az account show --query id -o tsv 2>/dev/null || true)"
tenant_id="$(az account show --query tenantId -o tsv 2>/dev/null || true)"
if [[ -z "${account_id}" || "${account_id}" == "${tenant_id}" ]]; then
  echo "Nenhuma subscricao Azure esta selecionada. Execute primeiro scripts/01-login-e-subscricao.sh" >&2
  exit 1
fi

if [[ ! -f "${HOME}/.ssh/id_ed25519.pub" ]]; then
  echo "Nao existe chave publica em ${HOME}/.ssh/id_ed25519.pub. Gere uma chave com ssh-keygen." >&2
  exit 1
fi

az group create --name "${RESOURCE_GROUP}" --location "${LOCATION}" --tags lab=vm-azure >/dev/null

az deployment group create \
  --resource-group "${RESOURCE_GROUP}" \
  --template-file "${REPO_ROOT}/infra/main.bicep" \
  --parameters "${REPO_ROOT}/infra/parameters.json" \
  --parameters adminPublicKey="$(cat "${HOME}/.ssh/id_ed25519.pub")" \
  --query "properties.outputs" \
  --output json
