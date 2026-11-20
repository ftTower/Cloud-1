Vagrant.configure("2") do |config|
  # Image Ubuntu 22.04 LTS (équivalent AMI Ubuntu sur AWS)
  config.vm.box = "ubuntu/jammy64"
  # config.vm.box = "generic/ubuntu2204"


  config.vm.define "ec2-sim" do |aws|
    aws.vm.hostname = "ip-172-31-10-15"
    aws.vm.network "private_network", ip: "192.168.56.10"

    # Dimensionnement proche d'une instance t3.small (2 vCPU, 2 Go RAM)
    aws.vm.provider "virtualbox" do |vb|
      vb.cpus = 2
      vb.memory = "2048"
    end

    # Création de l'utilisateur 'ubuntu' (standard sur AWS EC2)
    aws.vm.provision "shell", inline: <<-SHELL
      useradd -m -s /bin/bash demo || true
      echo "demo ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/demo
      mkdir -p /home/demo/.ssh
      cp /home/vagrant/.ssh/authorized_keys /home/demo/.ssh/
      chown -R demo:demo /home/demo/.ssh
      chmod 700 /home/demo/.ssh
      chmod 600 /home/demo/.ssh/authorized_keys
    SHELL
  
  end
end