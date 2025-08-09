# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
  # Sử dụng Ubuntu 20.04 LTS
  config.vm.box = "ubuntu/focal64"
  
  # Cấu hình mạng - port forwarding
  config.vm.network "forwarded_port", guest: 80, host: 8080
  config.vm.network "forwarded_port", guest: 3306, host: 3306
  
  # Cấu hình private network
  config.vm.network "private_network", ip: "192.168.56.10"
  
  # Cấu hình shared folder
  config.vm.synced_folder "./www", "/var/www/html", owner: "www-data", group: "www-data"
  
  # Cấu hình tài nguyên VM
  config.vm.provider "virtualbox" do |vb|
    vb.name = "LAMP-Server"
    vb.memory = "1024"
    vb.cpus = 2
  end
  
  # Chạy script cài đặt LAMP
  config.vm.provision "shell", path: "install-lamp.sh"
  
  # Thông báo sau khi cài đặt
  config.vm.post_up_message = <<-MSG
    ================================================
    LAMP Server đã được cài đặt thành công!
    
    Truy cập website tại:
    - http://localhost:8080
    - http://192.168.56.10
    
    Thông tin MySQL:
    - Username: root
    - Password: root123
    - Database: lamp_db
    ================================================
  MSG
end