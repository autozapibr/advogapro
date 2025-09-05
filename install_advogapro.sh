#!/bin/bash

# AdvogaPro Installer Script
# For Ubuntu 22.04 VPS
# Domain: adv.autozapi.com

# Exit on any error
set -e

echo "====================================================="
echo "   AdvogaPro - Automatic Installation Script"
echo "====================================================="
echo ""

# Check if script is run as root
if [ "$(id -u)" != "0" ]; then
   echo "Este script deve ser executado como root" 1>&2
   exit 1
fi

# Update system
echo "Atualizando o sistema..."
apt update
apt upgrade -y

# Install dependencies
echo "Instalando dependências..."
apt install -y curl git nginx certbot python3-certbot-nginx nodejs npm unzip

# Install latest Node.js
echo "Instalando Node.js mais recente..."
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs

# Verify installations
echo "Versão do Node.js:"
node -v
echo "Versão do NPM:"
npm -v

# Install PM2
echo "Instalando PM2 para gerenciar a aplicação..."
npm install -g pm2

# Create app directory
echo "Criando diretório da aplicação..."
mkdir -p /var/www/advogapro

# Ask for repository or archive
echo ""
echo "Como deseja instalar o AdvogaPro?"
echo "1) Clonar do GitHub (forneça a URL do repositório)"
echo "2) Fazer upload do código (você precisa fazer upload manualmente depois)"

read -p "Escolha (1/2): " install_choice

if [ "$install_choice" = "1" ]; then
    read -p "URL do repositório Git: " git_repo
    echo "Clonando o repositório..."
    git clone "$git_repo" /var/www/advogapro/temp
    mv /var/www/advogapro/temp/* /var/www/advogapro/
    mv /var/www/advogapro/temp/.* /var/www/advogapro/ 2>/dev/null || true
    rm -rf /var/www/advogapro/temp
else
    echo "Por favor, faça upload dos arquivos para /var/www/advogapro/ usando SCP ou SFTP"
    echo "Por exemplo: scp -r /caminho/local/advogapro/* root@31.97.166.18:/var/www/advogapro/"
    read -p "Pressione Enter quando o upload estiver completo..."
fi

# Navigate to app directory
cd /var/www/advogapro

# Install dependencies
echo "Instalando dependências do projeto..."
npm install

# Build the project
echo "Compilando o projeto..."
npm run build

# Configure Nginx
echo "Configurando Nginx..."
cat > /etc/nginx/sites-available/advogapro << 'EOF'
server {
    listen 80;
    server_name adv.autozapi.com;
    root /var/www/advogapro/dist;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location ~ \.html$ {
        add_header Cache-Control "no-cache";
    }

    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires max;
        add_header Cache-Control "public";
    }

    # Security headers
    add_header X-Content-Type-Options nosniff;
    add_header X-Frame-Options "SAMEORIGIN";
    add_header X-XSS-Protection "1; mode=block";
}
EOF

# Enable the site
ln -sf /etc/nginx/sites-available/advogapro /etc/nginx/sites-enabled/

# Remove default site if exists
rm -f /etc/nginx/sites-enabled/default

# Test nginx config
nginx -t

# Restart nginx
systemctl restart nginx

# Setup SSL with Let's Encrypt
echo "Configurando SSL com Let's Encrypt..."
certbot --nginx -d adv.autozapi.com --non-interactive --agree-tos --email admin@autozapi.com

# Setup PM2 to run the application
echo "Configurando PM2 para executar a aplicação..."
cd /var/www/advogapro
pm2 start npm --name "advogapro" -- run preview

# Save PM2 configuration to start on boot
pm2 save
pm2 startup

# Setup daily renew for SSL certificates
echo "Configurando renovação diária de certificados SSL..."
(crontab -l 2>/dev/null; echo "0 3 * * * certbot renew --quiet") | crontab -

# Creating a script for easy updates
cat > /var/www/advogapro/update.sh << 'EOF'
#!/bin/bash

# Exit on any error
set -e

# Navigate to app directory
cd /var/www/advogapro

# Pull latest changes if using git
if [ -d ".git" ]; then
    echo "Atualizando código do repositório..."
    git pull
fi

# Install dependencies
echo "Atualizando dependências..."
npm install

# Build the project
echo "Recompilando o projeto..."
npm run build

# Restart the application
echo "Reiniciando a aplicação..."
pm2 restart advogapro

echo "AdvogaPro foi atualizado com sucesso!"
EOF

chmod +x /var/www/advogapro/update.sh

echo "====================================================="
echo "  AdvogaPro foi instalado com sucesso!"
echo "====================================================="
echo ""
echo "Acesse o sistema em: https://adv.autozapi.com"
echo ""
echo "Para atualizar no futuro, execute:"
echo "  /var/www/advogapro/update.sh"
echo ""
echo "Para ver os logs da aplicação:"
echo "  pm2 logs advogapro"
echo ""
echo "Para reiniciar a aplicação:"
echo "  pm2 restart advogapro"
echo ""
echo "====================================================="
