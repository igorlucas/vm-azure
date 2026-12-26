#Requires -Version 5.1
<#
.SYNOPSIS
  Signs in to Azure and selects a subscription for the VM lab.
  Subscription IDs stay in the local session or in the untracked .env file.
#>
$ErrorActionPreference = 'Stop'

function Import-LabEnv {
    $envFile = Join-Path (Split-Path -Parent $PSScriptRoot) '.env'
    if (-not (Test-Path $envFile)) {
        return
    }

    Get-Content $envFile | ForEach-Object {
        $line = $_.Trim()
        if (-not $line -or $line.StartsWith('#') -or $line -notmatch '=') {
            return
        }
        $name, $value = $line.Split('=', 2)
        if ($name -and $value -and $value -ne '<SubscriptionId>') {
            Set-Item -Path "Env:$name" -Value $value.Trim()
        }
    }
}

Import-LabEnv

Write-Host 'A iniciar sessao no Azure...'
az login | Out-Null

$accounts = az account list --query "[?state=='Enabled']" -o json | ConvertFrom-Json
if (-not $accounts -or $accounts.Count -eq 0) {
    throw 'Nenhuma subscricao Azure ativa foi encontrada. Crie ou associe uma subscricao e volte a executar este script.'
}

$subscriptionId = $env:AZURE_SUBSCRIPTION_ID
if ([string]::IsNullOrWhiteSpace($subscriptionId) -or $subscriptionId -eq '<SubscriptionId>') {
    Write-Host ''
    Write-Host 'Subscricoes disponiveis nesta sessao local:'
    az account list --query "[?state=='Enabled'].{Name:name, Default:isDefault}" -o table
    $subscriptionId = Read-Host 'Cole o SubscriptionId a usar neste laboratorio'
}

if ([string]::IsNullOrWhiteSpace($subscriptionId) -or $subscriptionId -eq '<SubscriptionId>') {
    throw 'E preciso indicar um SubscriptionId no .env local ou no pedido interativo.'
}

az account set --subscription $subscriptionId
az account show --query "{Name:name}" -o table
Write-Host 'Subscricao selecionada. Pode seguir para scripts/02-criar-vm.ps1'
