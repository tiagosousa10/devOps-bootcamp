#!/bin/bash

echo "----------------------"
echo "Atualizando o servidor"
echo "----------------------"
sudo apt-get update 
sudo apt-get upgrade -y

echo "------------------"
echo "Instalando o Apache"
echo "------------------"
sudo apt install apache2 -y

echo "-----------------------------------"
echo "Clonando o repositório da aplicação"
echo "-----------------------------------"
sudo git clone https://github.com/denilsonbonatti/mundo-invertido.git
cd mundo-invertido
sudo cp -R * /var/www/html

echo "--------------------------------"
echo "Exibindo o ip atual do servidor"
echo "--------------------------------"
ip a

