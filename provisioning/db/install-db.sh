#!/usr/bin/env bash
set -e

export DEBIAN_FRONTEND=noninteractive

# Variables de configuration alignées sur .env.example
DB_NAME="webapp_db"
DB_USER="ndi"
DB_PASS="76ca263f0b20ac11903f14621f262e8b8b808768f008f3d239303bf2a9a47b38"
APP_IP="192.168.56.10"

echo "===> [srv-db] Mise à jour des dépôts..."
apt-get update -y

echo "===> [srv-db] Installation du serveur de base de données..."
apt-get install -y default-mysql-server

echo "===> [srv-db] Configuration de l'accès réseau (bind-address)..."
CONF_FILE="/etc/mysql/mariadb.conf.d/50-server.cnf"
if [ -f "$CONF_FILE" ]; then
    sed -i 's/bind-address\s*=\s*127.0.0.1/bind-address = 0.0.0.0/' "$CONF_FILE"
fi

systemctl restart mariadb || systemctl restart mysql

echo "===> [srv-db] Création de la base de données et de l'utilisateur ${DB_USER}..."
mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS ${DB_NAME} CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Création de l'utilisateur 'ndi' restreint à l'IP de srv-app
CREATE USER IF NOT EXISTS '${DB_USER}'@'${APP_IP}' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'${APP_IP}';
FLUSH PRIVILEGES;
EOF

echo "===> [srv-db] Configuration BDD terminée !"