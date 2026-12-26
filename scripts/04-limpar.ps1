#Requires -Version 5.1
<#
.SYNOPSIS
  Deletes the lab resource group and every resource created with it.
#>
param(
    [string]$ResourceGroup = 'rg-vm-azure-lab'
)

$ErrorActionPreference = 'Stop'

$exists = az group exists --name $ResourceGroup
if ($exists -ne 'true') {
    Write-Host "O grupo $ResourceGroup ja nao existe."
    exit 0
}

Write-Host "A apagar o grupo de recursos $ResourceGroup. Esta acao e irreversivel."
az group delete --name $ResourceGroup --yes --no-wait
Write-Host 'Pedido de eliminacao enviado. Confirme no portal ou com: az group exists --name rg-vm-azure-lab'
