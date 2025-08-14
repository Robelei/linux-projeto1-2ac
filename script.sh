#! bin/bash

echo ' Atualizando o sistema'
apt-get update
apt-get upgrade -y
apt-get apache2 -y
apt-get unzip -y

echo ' Baixando o site'
cd /temp
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
unzip main.zip
cd linux-site-dio-main

cp -r * /var/www/html/
