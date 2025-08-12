#!/bin/bash

set -e  # Salir si hay error

echo "Actualizando paquetes e instalando dependencias..."
sudo apt-get update
sudo apt-get install ca-certificates curl


echo "Creando directorio para la clave GPG de Docker..."
sudo install -m 0755 -d /etc/apt/keyrings

echo "Descargando la clave GPG oficial de Docker..."
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc

echo "Ajustando permisos de la clave..."
sudo chmod a+r /etc/apt/keyrings/docker.asc

echo "Agregando el repositorio oficial de Docker..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "Actualizando la lista de paquetes..."
sudo apt-get update

echo "Instalando Docker y complementos..."
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "Docker instalado correctamente."
echo "Verificando la instalación de Docker..."
sudo docker run hello-world