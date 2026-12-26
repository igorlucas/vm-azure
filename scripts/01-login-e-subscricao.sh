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

echo "A iniciar sessao no Azure..."
az login >/dev/null

subscription_id="${AZURE_SUBSCRIPTION_ID:-}"
if [[ -z "${subscription_id}" || "${subscription_id}" == "<SubscriptionId>" ]]; then
  echo
  echo "Subscricoes disponiveis nesta sessao local:"
  az account list --query "[?state=='Enabled'].{Name:name, Default:isDefault}" -o table
  read -r -p "Cole o SubscriptionId a usar neste laboratorio: " subscription_id
fi

if [[ -z "${subscription_id}" || "${subscription_id}" == "<SubscriptionId>" ]]; then
  echo "E preciso indicar um SubscriptionId no .env local ou no pedido interativo." >&2
  exit 1
fi

az account set --subscription "${subscription_id}"
az account show --query "{Name:name}" -o table
echo "Subscricao selecionada. Pode seguir para scripts/02-criar-vm.sh"
