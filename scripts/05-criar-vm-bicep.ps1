#Requires -Version 5.1
<#
.SYNOPSIS
  Deploys the same lab VM from the Bicep template in infra/.
#>
param(
    [string]$ResourceGroup = 'rg-vm-azure-lab',
    [string]$Location = 'westeurope'
)

$ErrorActionPreference = 'Stop'

$account = az account show -o json 2>$null | ConvertFrom-Json
if (-not $account -or $account.id -eq $account.tenantId) {
    throw 'Nenhuma subscricao Azure esta selecionada. Execute primeiro scripts/01-login-e-subscricao.ps1'
}

$publicKeyPath = Join-Path $HOME '.ssh\id_ed25519.pub'
if (-not (Test-Path $publicKeyPath)) {
    throw "Nao existe chave publica em $publicKeyPath. Execute primeiro scripts/02-criar-vm.ps1 ou gere uma chave com ssh-keygen."
}

$publicKey = (Get-Content -Raw $publicKeyPath).Trim()
$repoRoot = Split-Path -Parent $PSScriptRoot
$template = Join-Path $repoRoot 'infra\main.bicep'
$parameters = Join-Path $repoRoot 'infra\parameters.json'

az group create --name $ResourceGroup --location $Location --tags lab=vm-azure | Out-Null

az deployment group create `
    --resource-group $ResourceGroup `
    --template-file $template `
    --parameters $parameters `
    --parameters adminPublicKey="$publicKey" `
    --query "properties.outputs" `
    --output json
