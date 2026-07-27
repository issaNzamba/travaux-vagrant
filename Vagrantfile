Vagrant.configure("2") do |config|

  # ----------------------------------------------------
  # VM 1 : Serveur Applicatif (Ubuntu)
  # ----------------------------------------------------
  config.vm.define "srv-app" do |app|
    app.vm.box = "ubuntu/jammy64"
    app.vm.hostname = "srv-app"
    app.vm.network "private_network", ip: "192.168.56.10"
    
    # Redirection de port pour accéder à Tomcat depuis ton PC hôte (http://localhost:8080)
    app.vm.network "forwarded_port", guest: 8080, host: 8080

    app.vm.provider "virtualbox" do |v|
      v.memory = 2048
      v.cpus = 2
    end

    app.vm.provision "shell", path: "provisioning/app/install-app.sh"
  end

  # ----------------------------------------------------
  # VM 2 : Serveur Base de Données (Debian)
  # ----------------------------------------------------
  config.vm.define "srv-db" do |db|
    db.vm.box = "debian/bullseye64"
    db.vm.hostname = "srv-db"
    db.vm.network "private_network", ip: "192.168.56.11"

    db.vm.provider "virtualbox" do |v|
      v.memory = 1024
      v.cpus = 1
    end

    db.vm.provision "shell", path: "provisioning/db/install-db.sh"
  end

end