#!/bin/bash

echo "=== Deploy CodeWave Solutions ==="

PROJECT_DIR="$(pwd)"

echo "1. Instalando Nginx..."
apt update -y
apt install nginx -y

echo "2. Criando diretório do site..."
mkdir -p /var/www/codewave
cp -r "$PROJECT_DIR/website/"* /var/www/codewave/

echo "3. Ajustando permissões..."
chown -R www-data:www-data /var/www/codewave
find /var/www/codewave -type d -exec chmod 755 {} \;
find /var/www/codewave -type f -exec chmod 644 {} \;

echo "4. Configurando Virtual Host..."
cp "$PROJECT_DIR/nginx/site.conf" /etc/nginx/sites-available/codewave.conf
ln -sf /etc/nginx/sites-available/codewave.conf /etc/nginx/sites-enabled/codewave.conf
rm -f /etc/nginx/sites-enabled/default

echo "5. Testando configuração..."
nginx -t || exit 1

echo "6. Reiniciando Nginx..."
systemctl enable nginx
systemctl restart nginx

echo "=== Deploy concluído com sucesso ==="
echo "Acesse: http://localhost"