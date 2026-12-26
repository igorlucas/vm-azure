# 02 - Criar a VM com Azure CLI

Este e o percurso principal do laboratorio. Os scripts em `scripts/` repetem estes comandos.

## 1. Sessao e subscricao

```powershell
az login
az account list --output table
az account set --subscription "<SubscriptionId>"
```

O SubscriptionId fica so na sessao local ou no ficheiro `.env`, que nao entra no Git.

## 2. Chave SSH

Se ainda nao existir `%USERPROFILE%\.ssh\id_ed25519.pub`:

```powershell
ssh-keygen -t ed25519 -C "vm-azure-lab"
```

## 3. Grupo de recursos

```powershell
az group create --name rg-vm-azure-lab --location westeurope --tags lab=vm-azure
```

## 4. Maquina virtual

```powershell
az vm create `
  --resource-group rg-vm-azure-lab `
  --name vm-lab-linux `
  --image Ubuntu2404 `
  --size Standard_B1s `
  --admin-username azureuser `
  --ssh-key-values "$HOME\.ssh\id_ed25519.pub" `
  --public-ip-sku Standard `
  --nsg-rule SSH `
  --tags lab=vm-azure
```

O comando cria tambem a VNet, a subnet, o NSG, o IP publico, a NIC e o disco do sistema. A saida JSON inclui `publicIpAddress`.

Atalho no Windows:

```powershell
.\scripts\02-criar-vm.ps1
```

## 5. Confirmar

```powershell
az vm list --resource-group rg-vm-azure-lab --show-details --output table
az vm show --resource-group rg-vm-azure-lab --name vm-lab-linux --show-details --query "{Estado:powerState, IP:publicIps, Privado:privateIps}" --output table
```

Referencia Microsoft: [Quickstart: Create a Linux VM with the Azure CLI](https://learn.microsoft.com/azure/virtual-machines/linux/quick-create-cli).
