#!/bin/bash

# Script tự động cài đặt LAMP Stack trên Ubuntu
# Author: LAMP Auto Installer
# Date: $(date)

echo "================================================"
echo "Bắt đầu cài đặt LAMP Stack..."
echo "================================================"

# Cập nhật hệ thống
echo "[1/6] Cập nhật hệ thống..."
apt-get update -y
apt-get upgrade -y

# Cài đặt Apache Web Server
echo "[2/6] Cài đặt Apache Web Server..."
apt-get install -y apache2
systemctl enable apache2
systemctl start apache2

# Cài đặt MySQL Server
echo "[3/6] Cài đặt MySQL Server..."
debconf-set-selections <<< 'mysql-server mysql-server/root_password password root123'
debconf-set-selections <<< 'mysql-server mysql-server/root_password_again password root123'
apt-get install -y mysql-server
systemctl enable mysql
systemctl start mysql

# Tạo database và user
echo "[4/6] Cấu hình MySQL..."
mysql -u root -proot123 <<EOF
CREATE DATABASE IF NOT EXISTS lamp_db;
CREATE USER IF NOT EXISTS 'lamp_user'@'localhost' IDENTIFIED BY 'lamp123';
GRANT ALL PRIVILEGES ON lamp_db.* TO 'lamp_user'@'localhost';
FLUSH PRIVILEGES;
EOF

# Cài đặt PHP và các module cần thiết
echo "[5/6] Cài đặt PHP và các module..."
apt-get install -y php libapache2-mod-php php-mysql php-curl php-gd php-mbstring php-xml php-zip

# Cấu hình Apache
echo "[6/6] Cấu hình Apache..."
# Thay đổi DirectoryIndex để ưu tiên PHP
sed -i 's/DirectoryIndex index.html index.cgi index.pl index.php index.xhtml index.htm/DirectoryIndex index.php index.html index.cgi index.pl index.xhtml index.htm/' /etc/apache2/mods-enabled/dir.conf

# Kích hoạt mod_rewrite
a2enmod rewrite

# Cấu hình Virtual Host
cat > /etc/apache2/sites-available/lamp-site.conf <<EOF
<VirtualHost *:80>
    ServerAdmin admin@localhost
    DocumentRoot /var/www/html
    ErrorLog \${APACHE_LOG_DIR}/error.log
    CustomLog \${APACHE_LOG_DIR}/access.log combined
    
    <Directory /var/www/html>
        Options Indexes FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>
</VirtualHost>
EOF

# Kích hoạt site và tắt default
a2ensite lamp-site.conf
a2dissite 000-default.conf

# Khởi động lại Apache
systemctl restart apache2

# Cài đặt phpMyAdmin (tùy chọn)
echo "Cài đặt phpMyAdmin..."
debconf-set-selections <<< 'phpmyadmin phpmyadmin/dbconfig-install boolean true'
debconf-set-selections <<< 'phpmyadmin phpmyadmin/app-password-confirm password root123'
debconf-set-selections <<< 'phpmyadmin phpmyadmin/mysql/admin-pass password root123'
debconf-set-selections <<< 'phpmyadmin phpmyadmin/mysql/app-pass password root123'
debconf-set-selections <<< 'phpmyadmin phpmyadmin/reconfigure-webserver multiselect apache2'
apt-get install -y phpmyadmin

# Tạo symbolic link cho phpMyAdmin
ln -sf /usr/share/phpmyadmin /var/www/html/phpmyadmin

# Cài đặt các công cụ bổ sung
echo "Cài đặt các công cụ bổ sung..."
apt-get install -y curl wget unzip git vim

# Thiết lập quyền cho thư mục web
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

# Tạo file info.php để test
cat > /var/www/html/info.php <<EOF
<?php
phpinfo();
?>
EOF

echo "================================================"
echo "Cài đặt LAMP Stack hoàn tất!"
echo "================================================"
echo "Thông tin hệ thống:"
echo "- Apache: $(apache2 -v | head -n1)"
echo "- MySQL: $(mysql --version)"
echo "- PHP: $(php -v | head -n1)"
echo "================================================"
echo "Truy cập:"
echo "- Website: http://localhost:8080"
echo "- PHP Info: http://localhost:8080/info.php"
echo "- phpMyAdmin: http://localhost:8080/phpmyadmin"
echo "================================================"