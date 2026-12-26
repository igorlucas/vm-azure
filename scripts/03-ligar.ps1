#Requires -Version 5.1
<#
.SYNOPSIS
  Opens an SSH session to the lab VM.
#>
param(
    [string]$ResourceGroup = 'rg-vm-azure-lab',
    [string]$VmName = 'vm-lab-linux',
    [string]$AdminUsername = 'azureuser'
)

$ErrorActionPreference = 'Stop'

$ip = az vm show --show-details --resource-group $ResourceGroup --name $VmName --query publicIps -o tsv
if ([string]::IsNullOrWhiteSpace($ip)) {
    throw "Nao foi encontrado IP publico para $VmName em $ResourceGroup."
}

Write-Host "A ligar a $AdminUsername@$ip ..."
ssh "$AdminUsername@$ip"
