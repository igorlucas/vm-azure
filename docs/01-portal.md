# 01 - Criar a VM no portal Azure

Este percurso mostra cada peca que o Azure cria por baixo: grupo de recursos, rede, IP publico, disco e a propria VM.

1. Abra [https://portal.azure.com](https://portal.azure.com) e escolha a subscricao do laboratorio.
2. Pesquise **Virtual machines** e selecione **Create** > **Azure virtual machine**.
3. No separador **Basics**:
   - Resource group: `rg-vm-azure-lab` (crie se ainda nao existir)
   - Virtual machine name: `vm-lab-linux`
   - Region: `West Europe`
   - Image: **Ubuntu Server 24.04 LTS**
   - Size: **Standard_B1s**
   - Authentication type: **SSH public key**
   - Username: `azureuser`
   - SSH public key source: use a chave em `%USERPROFILE%\.ssh\id_ed25519.pub`, ou peca ao portal para gerar um par novo
4. No separador **Networking**:
   - Public IP: criar um novo, SKU **Standard**
   - NIC network security group: **Basic**
   - Public inbound ports: **SSH (22)**
5. Deixe os restantes valores por omissao e selecione **Review + create** > **Create**.
6. Quando o deployment terminar, abra o recurso da VM e copie o **Public IP address**.

Ligacao:

```powershell
ssh azureuser@<IP_PUBLICO>
```

No primeiro acesso, confirme a impressao digital da chave do servidor com `yes`.

Siga para [04-verificar-e-ligar.md](04-verificar-e-ligar.md) e, no fim, para [05-limpeza.md](05-limpeza.md).
