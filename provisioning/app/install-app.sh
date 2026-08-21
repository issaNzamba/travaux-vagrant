#!/usr/bin/env bash
set -e

export DEBIAN_FRONTEND=noninteractive

echo "===> [srv-app - Ubuntu Jammy] Mise à jour des paquets..."
apt-get update -y

echo "===> [srv-app - Ubuntu Jammy] Installation des JDK Java (8, 11, 17)..."
apt-get install -y openjdk-8-jdk openjdk-11-jdk openjdk-17-jdk

echo "===> [srv-app - Ubuntu Jammy] Installation de Tomcat 9..."
apt-get install -y tomcat9 tomcat9-admin

echo "===> [srv-app - Ubuntu Jammy] Installation du client MySQL..."
apt-get install -y default-mysql-client

echo "===> [srv-app - Ubuntu Jammy] Configuration de Java 17 par défaut..."
update-java-alternatives --set java-1.17.0-openjdk-amd64 || true

echo "===> [srv-app - Ubuntu Jammy] Activation et démarrage de Tomcat 9..."
systemctl enable tomcat9
systemctl restart tomcat9

echo "===> [srv-app - Ubuntu Jammy] Provisioning terminé !"
echo "Versions Java disponibles sur le serveur :"
update-java-alternatives --list || true

exit 0
