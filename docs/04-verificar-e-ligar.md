# 04 - Verificar e ligar

## Estado da VM

```powershell
az vm get-instance-view --resource-group rg-vm-azure-lab --name vm-lab-linux --query "instanceView.statuses[1].displayStatus" --output tsv
```

O valor esperado e `VM running`.

## IP publico

```powershell
az vm show --show-details --resource-group rg-vm-azure-lab --name vm-lab-linux --query publicIps --output tsv
```

## SSH

```powershell
ssh azureuser@<IP_PUBLICO>
```

Ou:

```powershell
.\scripts\03-ligar.ps1
```

Dentro da VM:

```bash
hostname
uname -a
uptime
exit
```

Se a ligacao falhar:

- Confirme que a VM esta `running`.
- Confirme que o NSG permite TCP 22.
- Confirme que esta a usar a chave privada correspondente a chave publica da VM.
- Em redes com inspecao SSH, tente a partir de outra rede ou do Cloud Shell.
