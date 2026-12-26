#Requires -Version 5.1
<#
.SYNOPSIS
  Creates the lab resource group and a small Ubuntu VM with SSH key authentication.
#>
param(
    [string]$ResourceGroup = 'rg-vm-azure-lab',
    [string]$Location = 'westeurope',
    [string]$VmName = 'vm-lab-linux',
    [string]$AdminUsername = 'azureuser',
    [string]$VmSize = 'Standard_B1s'
)

$ErrorActionPreference = 'Stop'

$envFile = Join-Path (Split-Path -Parent $PSScriptRoot) '.env'
if (Test-Path $envFile) {
    Get-Content $envFile | ForEach-Object {
        $line = $_.Trim()
        if (-not $line -or $line.StartsWith('#') -or $line -notmatch '=') {
            return
        }
        $name, $value = $line.Split('=', 2)
        if ($name -and $value -and $value -notmatch '^<.*>$') {
            Set-Item -Path "Env:$name" -Value $value.Trim()
        }
    }
}

if ($env:AZURE_RESOURCE_GROUP) { $ResourceGroup = $env:AZURE_RESOURCE_GROUP }
if ($env:AZURE_LOCATION) { $Location = $env:AZURE_LOCATION }
if ($env:AZURE_VM_NAME) { $VmName = $env:AZURE_VM_NAME }
if ($env:AZURE_ADMIN_USERNAME) { $AdminUsername = $env:AZURE_ADMIN_USERNAME }
if ($env:AZURE_VM_SIZE) { $VmSize = $env:AZURE_VM_SIZE }

$account = az account show -o json 2>$null | ConvertFrom-Json
if (-not $account -or $account.id -eq $account.tenantId) {
    throw 'Nenhuma subscricao Azure esta selecionada. Execute primeiro scripts/01-login-e-subscricao.ps1'
}

$sshDir = Join-Path $HOME '.ssh'
$privateKey = Join-Path $sshDir 'id_ed25519'
$publicKey = "$privateKey.pub"

if (-not (Test-Path $publicKey)) {
    New-Item -ItemType Directory -Force -Path $sshDir | Out-Null
    Write-Host "A gerar chave SSH em $privateKey"
    ssh-keygen -t ed25519 -f $privateKey -N '""' -C 'vm-azure-lab' | Out-Null
}

Write-Host "A criar o grupo de recursos $ResourceGroup em $Location..."
az group create --name $ResourceGroup --location $Location --tags lab=vm-azure | Out-Null

Write-Host "A criar a VM $VmName ($VmSize, Ubuntu 24.04)..."
$result = az vm create `
    --resource-group $ResourceGroup `
    --name $VmName `
    --image Ubuntu2404 `
    --size $VmSize `
    --admin-username $AdminUsername `
    --ssh-key-values $publicKey `
    --public-ip-sku Standard `
    --nsg-rule SSH `
    --tags lab=vm-azure `
    --output json | ConvertFrom-Json

Write-Host ''
Write-Host 'VM criada.'
Write-Host ("IP publico: {0}" -f $result.publicIpAddress)
Write-Host ("SSH: ssh {0}@{1}" -f $AdminUsername, $result.publicIpAddress)
Write-Host 'Quando terminar o laboratorio, execute scripts/04-limpar.ps1 para apagar o grupo de recursos.'
