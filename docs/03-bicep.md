# 03 - Criar a VM com Bicep

O ficheiro [`infra/main.bicep`](../infra/main.bicep) descreve os mesmos recursos do percurso CLI:

- NSG com regra SSH
- VNet `10.20.0.0/16` e subnet `10.20.1.0/24`
- IP publico Standard
- NIC
- VM Ubuntu 24.04 com autenticacao so por chave SSH

## Deploy

```powershell
az group create --name rg-vm-azure-lab --location westeurope --tags lab=vm-azure

az deployment group create `
  --resource-group rg-vm-azure-lab `
  --template-file infra/main.bicep `
  --parameters infra/parameters.json `
  --parameters adminPublicKey="$(Get-Content -Raw $HOME\.ssh\id_ed25519.pub)"
```

Atalho:

```powershell
.\scripts\05-criar-vm-bicep.ps1
```

A saida do deployment inclui `publicIpAddress` e `sshCommand`.

Use este percurso quando quiser repetir o laboratorio de forma declarativa. Use o CLI quando quiser ver cada comando isolado.
