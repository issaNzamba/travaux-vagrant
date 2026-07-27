# Projet Infrastructure Vagrant Multi-Machine (App + DB)

Ce projet orchestre un environnement de développement local multi-machines reproduisant une architecture de production découplée.

## 🏗️ Architecture

| Machine | Système | IP Privée | Rôle / Composants |
| :--- | :--- | :--- | :--- |
| **srv-app** | Ubuntu 22.04 LTS | `192.168.56.10` | Serveur Web / Application (JDK 8/11/17, Tomcat 9, MySQL Client) |
| **srv-db** | Debian 11 | `192.168.56.11` | Serveur de Base de Données (MariaDB / MySQL Server) |

---

## 🚀 Démarrage rapide

### Prérequis
* [VirtualBox](https://www.virtualbox.org/) (v7.0+)
* [Vagrant](https://www.vagrantup.org/) (v2.2+)

### Lancement des machines
```bash
# 1. Cloner le projet et se placer dans le dossier
cd travaux-vagrant

# 2. Copier le fichier de configuration des variables d'environnement
cp .env.example .env

# 3. Démarrer et provisionner les deux VM
vagrant up

## 🧪 Connexion et Vérifications

### 1. Serveur Applicatif & Tomcat (`srv-app`)

Accède à l'interface de Tomcat depuis ton navigateur hôte sur [http://localhost:8080](http://localhost:8080) :

![Page d'accueil Apache Tomcat 9](docs/images/tomcat-welcome.png)

Connexion en SSH au serveur applicatif Ubuntu :
```bash
vagrant ssh srv-app

![Terminal srv-app](docs/images/ssh-srv-app.png)


### 2. Serveur Base de Données (srv-db)

Connexion en SSH au serveur de base de donnnées Debian :
```bash
vagrant ssh srv-db

![Terminal srv-db](docs/images/ssh-srv-db.png)
