# 🚀 Infrastructure Vagrant Multi-Machine (App + DB)

Ce projet orchestre un environnement de développement local multi-machines reproduisant une architecture de production découplée via une approche **Infrastructure as Code (IaC)**.

---

## 📝 Description du Projet

Le projet **`travaux-vagrant`** automatise le déploiement et la configuration de deux machines virtuelles isolées mais interconnectées. Il sépare la couche applicative (Serveur Web & Runtime Java) de la couche de persistance (Serveur de Base de Données) pour simuler un environnement réel d'entreprise.

---

## 🛠️ Technologies Utilisées

| Catégorie | Technologies |
| :--- | :--- |
| **Virtualisation & IaC** | ![Vagrant](https://img.shields.io/badge/Vagrant-1868F2?style=flat-square&logo=vagrant&logoColor=white) ![VirtualBox](https://img.shields.io/badge/VirtualBox-21416E?style=flat-square&logo=virtualbox&logoColor=white) |
| **Systèmes d'Exploitation** | ![Ubuntu](https://img.shields.io/badge/Ubuntu_22.04-E95420?style=flat-square&logo=ubuntu&logoColor=white) ![Debian](https://img.shields.io/badge/Debian_11-A81D33?style=flat-square&logo=debian&logoColor=white) |
| **Runtime & Serveur Web** | ![Java](https://img.shields.io/badge/Java_8_/_11_/_17-ED8B00?style=flat-square&logo=openjdk&logoColor=white) ![Apache Tomcat](https://img.shields.io/badge/Apache_Tomcat_9-F8DC75?style=flat-square&logo=apache-tomcat&logoColor=black) |
| **Base de Données** | ![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=flat-square&logo=mariadb&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL_Client-4479A1?style=flat-square&logo=mysql&logoColor=white) |
| **Automation & Scripting** | ![Bash](https://img.shields.io/badge/Bash_Shell-4EAA25?style=flat-square&logo=gnu-bash&logoColor=white) |
| **Gestion de Code & Flux** | ![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white) ![GitFlow](https://img.shields.io/badge/GitFlow-Workflow-blue?style=flat-square) ![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white) |

---

## 🏗️ Architecture Réseau & Serveurs

L'infrastructure repose sur deux machines virtuelles interconnectées sur un réseau privé dédié (`192.168.56.0/24`) :

| Nom VM | OS / Image | IP Privée | Services & Rôles |
| :--- | :--- | :--- | :--- |
| **`srv-app`** | Ubuntu 22.04 LTS (`ubuntu/jammy64`) | `192.168.56.10` | • Java JDK 8, 11, 17 (Java 17 par défaut)<br>• Apache Tomcat 9 (Redirection port hôte `8080`) <br>• Client MySQL (`default-mysql-client`) |
| **`srv-db`** | Debian 11 (`debian/bullseye64`) | `192.168.56.11` | • Serveur MariaDB / MySQL<br>• BDD : `webapp_db`<br>• Utilisateur dédié : `ndi` |

---

## 🚀 Démarrage Rapide

### Prérequis
* [VirtualBox](https://www.virtualbox.org/) (7.0+)
* [Vagrant](https://www.vagrantup.org/) (2.2+)
* [Git](https://git-scm.com/)

### Lancement
```bash
# 1. Cloner le projet
git clone https://github.com/issaNzamba/travaux-vagrant.git
cd travaux-vagrant

# 2. Lancer et provisionner automatiquement l'infrastructure
vagrant up
```

---

## 🧪 Connexion, Tests et Captures d'Écran

### 1. Validation de Tomcat (`srv-app`)
L'interface web d'Apache Tomcat 9 est directement accessible depuis la machine hôte sur [http://localhost:8080](http://localhost:8080) :

![Page d'accueil Apache Tomcat 9](./docs/images/tomcat-welcome.png)

### 2. Accès SSH au Serveur Applicatif (`srv-app`)
```bash
vagrant ssh srv-app
```
![Terminal srv-app](./docs/images/ssh-srv-app.png)

### 3. Accès SSH au Serveur de Base de Données (`srv-db`)
```bash
vagrant ssh srv-db
```
![Terminal srv-db](./docs/images/ssh-srv-db.png)

### 4. Validation de la connexion BDD inter-VM
Depuis le terminal de `srv-app`, la connexion distante à MariaDB sur `srv-db` est validée :
```bash
ping -c 4 192.168.56.11
mysql -h 192.168.56.11 -u ndi -p -e "SHOW DATABASES;"
mysql -h 192.168.56.11 -u ndi -p webapp_db -e "CREATE TABLE test (id INT); SHOW TABLES;"
```

---

## 🧹 Administration des Machines

* **Éteindre les VM :** `vagrant halt`
* **Redémarrer les VM :** `vagrant reload`
* **Relancer le provisionnement :** `vagrant provision`
* **Supprimer l'environnement :** `vagrant destroy -f`