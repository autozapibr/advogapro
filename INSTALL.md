# AdvogaPro - Guia de Instalação

Este documento contém instruções para instalar o AdvogaPro em sua VPS Ubuntu.

## Requisitos

- VPS com Ubuntu 22.04 ou superior
- Acesso SSH como root
- Domínio apontado para o IP da VPS (no caso, adv.autozapi.com -> 31.97.166.18)

## Instruções de Instalação

### 1. Conecte-se à sua VPS via SSH

```bash
ssh root@31.97.166.18
# Senha: 4ut0Z@pVPS123
```

### 2. Faça upload do script de instalação

A partir do seu computador local, execute:

```bash
scp c:\Github\advogapro\install_advogapro.sh root@31.97.166.18:/root/
```

### 3. Execute o script de instalação

Na sua VPS, execute:

```bash
cd /root
chmod +x install_advogapro.sh
./install_advogapro.sh
```

### 4. Siga as instruções do instalador

O instalador irá perguntar como você deseja instalar o código:

1. **Opção 1: Clonar do GitHub** - Se seu código está em um repositório Git, escolha esta opção e forneça a URL do repositório.
   
2. **Opção 2: Upload manual** - O instalador criará o diretório necessário e você deverá fazer upload dos arquivos manualmente.
   
   Para fazer o upload, execute no seu computador local:
   
   ```bash
   cd c:\Github\advogapro
   scp -r * root@31.97.166.18:/var/www/advogapro/
   ```

## Após a Instalação

O sistema estará acessível em: https://adv.autozapi.com

### Comandos Úteis

**Para verificar os logs:**
```bash
pm2 logs advogapro
```

**Para reiniciar a aplicação:**
```bash
pm2 restart advogapro
```

**Para atualizar o sistema:**
```bash
/var/www/advogapro/update.sh
```

## Troubleshooting

Se encontrar problemas após a instalação:

1. **Verifique os logs da aplicação:**
   ```bash
   pm2 logs advogapro
   ```

2. **Verifique os logs do Nginx:**
   ```bash
   cat /var/log/nginx/error.log
   ```

3. **Reinicie os serviços:**
   ```bash
   systemctl restart nginx
   pm2 restart advogapro
   ```

## Segurança

O instalador já configura:

- HTTPS com Let's Encrypt
- Headers de segurança no Nginx
- Renovação automática dos certificados SSL

Para maior segurança, considere:
1. Alterar a senha do usuário root
2. Configurar um firewall (UFW)
3. Desabilitar login SSH com senha e usar chaves SSH
