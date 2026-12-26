# 00 - Pre-requisitos

Antes de criar a maquina virtual, confirme estes pontos.

## Conta e subscricao

- Uma conta Microsoft com acesso ao [portal Azure](https://portal.azure.com).
- Uma **subscricao** ativa. Sem subscricao o Azure CLI autentica, mas nao cria recursos.
- Permissao para criar grupos de recursos, redes e maquinas virtuais nessa subscricao.

A subscricao e escolhida no computador de quem executa o laboratorio. Nao coloque o SubscriptionId, o tenant nem o email da conta neste repositorio.

Copie o modelo local e preencha-o so na sua maquina:

```powershell
Copy-Item .env.example .env
```

No `.env`, substitua o placeholder pelo identificador da subscricao. Depois:

```powershell
az login
az account list --output table
az account set --subscription "<SubscriptionId>"
az account show --query "{Name:name}" --output table
```

Ou execute `scripts/01-login-e-subscricao.ps1`.

## Ferramentas locais

| Ferramenta | Para que serve | Como confirmar |
| --- | --- | --- |
| Azure CLI | Criar e apagar recursos | `az --version` |
| OpenSSH | Ligar a VM Linux | `ssh -V` |
| Git | Sincronizar este repositorio | `git --version` |

Opcional: [Azure Cloud Shell](https://shell.azure.com) se preferir nao usar o CLI local.

## Custo

A VM do laboratorio usa `Standard_B1s` e disco `StandardSSD_LRS`. Mesmo parada, o disco e o IP publico Standard continuam a gerar custo. No fim, apague o grupo de recursos com `scripts/04-limpar.ps1`.

## Rede

A porta 22 (SSH) fica aberta no NSG para o laboratorio. Em uso real, restrinja a origem ao seu IP publico.
