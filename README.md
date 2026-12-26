# Laboratorio: criar uma maquina virtual no Azure

Template para criar, aceder e apagar uma VM Linux no Azure. Os valores de conta, tenant e subscricao ficam so no ambiente local de quem executa o laboratorio.

A VM de referencia:

| Item | Valor |
| --- | --- |
| Grupo de recursos | `rg-vm-azure-lab` |
| Nome | `vm-lab-linux` |
| Regiao | `West Europe` |
| Imagem | Ubuntu Server 24.04 LTS |
| Tamanho | `Standard_B1s` |
| Utilizador | `azureuser` |
| Acesso | SSH com chave, porta 22 |

## Percurso

1. [Pre-requisitos](docs/00-pre-requisitos.md) - conta, subscricao, CLI e custo
2. [Portal](docs/01-portal.md) - criar a VM no portal Azure
3. [Azure CLI](docs/02-cli.md) - criar a VM com comandos
4. [Bicep](docs/03-bicep.md) - criar a mesma VM de forma declarativa
5. [Verificar e ligar](docs/04-verificar-e-ligar.md) - estado, IP e SSH
6. [Limpeza](docs/05-limpeza.md) - apagar o grupo de recursos

## Arranque rapido no Windows

```powershell
Copy-Item .env.example .env
# Edite .env e indique a subscricao local. Nao grave este ficheiro no Git.

.\scripts\01-login-e-subscricao.ps1
.\scripts\02-criar-vm.ps1
.\scripts\03-ligar.ps1
.\scripts\04-limpar.ps1
```

Os mesmos passos existem em Bash para Cloud Shell ou Linux (`scripts/*.sh`).

## Estrutura

```text
docs/                 guias do laboratorio
scripts/              PowerShell e Bash
infra/main.bicep      template da VM, rede e NSG
infra/parameters.json parametros do laboratorio
.env.example          modelo local, sem valores reais
```

## Custo e seguranca

A VM pequena ainda gera custo enquanto o disco e o IP publico existirem. Apague o grupo no fim.

Nao grave neste repositorio:

- IDs de subscricao, tenant ou diretorio
- emails, nomes de conta ou tokens
- chaves privadas, passwords ou ficheiros `.azure`
- o ficheiro `.env` com valores reais

O `.gitignore` ja exclui esses ficheiros. Use apenas placeholders como `<SubscriptionId>`.
