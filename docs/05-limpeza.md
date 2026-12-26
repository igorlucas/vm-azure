# 05 - Limpeza

O laboratorio termina quando o grupo de recursos deixa de existir. Assim apaga a VM, o disco, a NIC, o IP publico, o NSG e a VNet de uma so vez.

```powershell
az group delete --name rg-vm-azure-lab --yes
```

Atalho:

```powershell
.\scripts\04-limpar.ps1
```

Confirmacao:

```powershell
az group exists --name rg-vm-azure-lab
```

O resultado esperado e `false`.

Parar a VM (`az vm deallocate`) reduz o custo de computacao, mas o disco e o IP publico continuam a ser cobrados. Para um laboratorio, a eliminacao do grupo e o passo correto.
