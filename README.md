# 🚀 LAMP Server với Vagrant

## 📋 Mô tả dự án

Dự án này tự động tạo ra một môi trường phát triển LAMP (Linux, Apache, MySQL, PHP) hoàn chỉnh sử dụng Vagrant và VirtualBox. Hệ thống sẽ tự động cài đặt và cấu hình tất cả các thành phần cần thiết.

## 🎯 Mục tiêu

- Tự động hóa việc tạo môi trường phát triển LAMP
- Cung cấp một website demo với giao diện đẹp
- Minh họa kết nối và thao tác với MySQL database
- Dễ dàng chia sẻ và tái tạo môi trường phát triển

## 🛠️ Yêu cầu hệ thống

- **VirtualBox**: Phiên bản 6.0 trở lên
- **Vagrant**: Phiên bản 2.2 trở lên
- **RAM**: Tối thiểu 2GB (máy ảo sử dụng 1GB)
- **Ổ cứng**: Tối thiểu 5GB dung lượng trống

## 📁 Cấu trúc dự án

```
Hand-on-Lab001/
├── Vagrantfile              # Cấu hình Vagrant
├── install-lamp.sh          # Script cài đặt LAMP
├── README.md               # Tài liệu hướng dẫn
└── www/                    # Thư mục chứa mã nguồn website
    ├── index.php           # Trang chủ
    └── demo.php            # Demo database
```

## 🚀 Hướng dẫn cài đặt

### Bước 1: Cài đặt VirtualBox

1. Tải VirtualBox từ: https://www.virtualbox.org/wiki/Downloads
2. Cài đặt theo hướng dẫn của hệ điều hành

### Bước 2: Cài đặt Vagrant

1. Tải Vagrant từ: https://www.vagrantup.com/downloads
2. Cài đặt theo hướng dẫn của hệ điều hành
3. Khởi động lại máy tính sau khi cài đặt

### Bước 3: Khởi chạy dự án

1. Mở Terminal/Command Prompt
2. Di chuyển đến thư mục dự án:
   ```bash
   cd Hand-on-Lab001
   ```

3. Khởi động máy ảo:
   ```bash
   vagrant up
   ```

4. Chờ quá trình cài đặt hoàn tất (khoảng 5-10 phút)

## 🌐 Truy cập website

Sau khi cài đặt thành công, bạn có thể truy cập:

- **Trang chủ**: http://localhost:8080
- **PHP Info**: http://localhost:8080/info.php
- **phpMyAdmin**: http://localhost:8080/phpmyadmin
- **Demo Database**: http://localhost:8080/demo.php
- **IP riêng**: http://192.168.56.10

## 🗄️ Thông tin Database

- **Host**: localhost
- **Database**: lamp_db
- **Username**: lamp_user
- **Password**: lamp123
- **Root Password**: root123

## 📝 Các lệnh Vagrant hữu ích

```bash
# Khởi động máy ảo
vagrant up

# Tạm dừng máy ảo
vagrant suspend

# Tiếp tục máy ảo
vagrant resume

# Khởi động lại máy ảo
vagrant reload

# Tắt máy ảo
vagrant halt

# Xóa máy ảo
vagrant destroy

# SSH vào máy ảo
vagrant ssh

# Kiểm tra trạng thái
vagrant status

# Chạy lại script cài đặt
vagrant provision
```

## 🔧 Tùy chỉnh

### Thay đổi cấu hình máy ảo

Chỉnh sửa file `Vagrantfile`:

```ruby
config.vm.provider "virtualbox" do |vb|
  vb.memory = "2048"  # Tăng RAM lên 2GB
  vb.cpus = 4         # Tăng CPU lên 4 cores
end
```

### Thêm website mới

1. Tạo file PHP mới trong thư mục `www/`
2. File sẽ tự động đồng bộ với máy ảo
3. Truy cập qua http://localhost:8080/ten-file.php

### Cài đặt thêm package

Chỉnh sửa file `install-lamp.sh` và thêm lệnh cài đặt:

```bash
apt-get install -y package-name
```

## 🐛 Xử lý sự cố

### Lỗi port đã được sử dụng

```bash
# Thay đổi port trong Vagrantfile
config.vm.network "forwarded_port", guest: 80, host: 8081
```

### Lỗi VirtualBox

```bash
# Cập nhật VirtualBox Guest Additions
vagrant plugin install vagrant-vbguest
vagrant vbguest
```

### Lỗi shared folder

```bash
# Khởi động lại với provision
vagrant reload --provision
```

### Reset hoàn toàn

```bash
vagrant destroy -f
vagrant up
```

## 📊 Tính năng

### ✅ Đã hoàn thành

- [x] Tự động cài đặt Ubuntu 20.04 LTS
- [x] Cài đặt Apache Web Server
- [x] Cài đặt MySQL Database
- [x] Cài đặt PHP và các module
- [x] Cấu hình phpMyAdmin
- [x] Trang web demo với giao diện đẹp
- [x] Demo kết nối database
- [x] Shared folder tự động
- [x] Port forwarding

### 🔄 Có thể mở rộng

- [ ] Cài đặt SSL certificate
- [ ] Thêm Redis cache
- [ ] Cài đặt Composer
- [ ] Thêm Node.js và npm
- [ ] Cấu hình email server
- [ ] Monitoring tools

## 🤝 Đóng góp

Mọi đóng góp đều được chào đón! Hãy tạo Pull Request hoặc báo cáo lỗi qua Issues.

## 📄 Giấy phép

Dự án này được phát hành dưới giấy phép MIT.

## 👨‍💻 Tác giả

Dự án được tạo ra nhằm mục đích học tập và minh họa việc sử dụng Vagrant để tự động hóa môi trường phát triển.

---

**Chúc bạn coding vui vẻ! 🎉**