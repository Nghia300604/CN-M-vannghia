#!/bin/bash

# LAMP Server - Script khởi động nhanh cho Linux/macOS
# Author: LAMP Auto Installer

# Màu sắc cho output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Hàm hiển thị header
show_header() {
    clear
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}           LAMP Server - Khởi động nhanh${NC}"
    echo -e "${BLUE}================================================${NC}"
    echo
}

# Hàm kiểm tra yêu cầu hệ thống
check_requirements() {
    echo -e "${YELLOW}[INFO]${NC} Kiểm tra các yêu cầu hệ thống..."
    
    # Kiểm tra Vagrant
    if ! command -v vagrant &> /dev/null; then
        echo -e "${RED}[ERROR]${NC} Vagrant chưa được cài đặt!"
        echo "Vui lòng tải và cài đặt Vagrant từ: https://www.vagrantup.com/downloads"
        exit 1
    fi
    
    # Kiểm tra VirtualBox
    if ! command -v vboxmanage &> /dev/null; then
        echo -e "${RED}[ERROR]${NC} VirtualBox chưa được cài đặt!"
        echo "Vui lòng tải và cài đặt VirtualBox từ: https://www.virtualbox.org/wiki/Downloads"
        exit 1
    fi
    
    echo -e "${GREEN}[INFO]${NC} Kiểm tra các yêu cầu hệ thống... OK"
    echo
}

# Hàm hiển thị menu
show_menu() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}                    MENU CHÍNH${NC}"
    echo -e "${BLUE}================================================${NC}"
    echo "1. Khởi động LAMP Server (vagrant up)"
    echo "2. Tạm dừng LAMP Server (vagrant suspend)"
    echo "3. Tiếp tục LAMP Server (vagrant resume)"
    echo "4. Khởi động lại LAMP Server (vagrant reload)"
    echo "5. Tắt LAMP Server (vagrant halt)"
    echo "6. Xóa LAMP Server (vagrant destroy)"
    echo "7. Kiểm tra trạng thái (vagrant status)"
    echo "8. SSH vào server (vagrant ssh)"
    echo "9. Mở website trong trình duyệt"
    echo "0. Thoát"
    echo -e "${BLUE}================================================${NC}"
    echo -n "Chọn tùy chọn (0-9): "
}

# Hàm khởi động server
start_server() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}           KHỞI ĐỘNG LAMP SERVER${NC}"
    echo -e "${BLUE}================================================${NC}"
    echo -e "${YELLOW}[INFO]${NC} Đang khởi động server... (Có thể mất 5-10 phút)"
    echo -e "${YELLOW}[INFO]${NC} Vui lòng đợi..."
    
    if vagrant up; then
        echo
        echo -e "${GREEN}[SUCCESS]${NC} Server đã khởi động thành công!"
        echo
        echo "Truy cập website tại:"
        echo "- Trang chủ: http://localhost:8080"
        echo "- PHP Info: http://localhost:8080/info.php"
        echo "- phpMyAdmin: http://localhost:8080/phpmyadmin"
        echo "- Demo Database: http://localhost:8080/demo.php"
        echo
    else
        echo -e "${RED}[ERROR]${NC} Có lỗi xảy ra khi khởi động server!"
    fi
    
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm tạm dừng server
suspend_server() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}            TẠM DỪNG LAMP SERVER${NC}"
    echo -e "${BLUE}================================================${NC}"
    vagrant suspend
    echo -e "${GREEN}[INFO]${NC} Server đã được tạm dừng."
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm tiếp tục server
resume_server() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}           TIẾP TỤC LAMP SERVER${NC}"
    echo -e "${BLUE}================================================${NC}"
    vagrant resume
    echo -e "${GREEN}[INFO]${NC} Server đã được tiếp tục."
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm khởi động lại server
reload_server() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}          KHỞI ĐỘNG LẠI LAMP SERVER${NC}"
    echo -e "${BLUE}================================================${NC}"
    vagrant reload
    echo -e "${GREEN}[INFO]${NC} Server đã được khởi động lại."
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm tắt server
halt_server() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}             TẮT LAMP SERVER${NC}"
    echo -e "${BLUE}================================================${NC}"
    vagrant halt
    echo -e "${GREEN}[INFO]${NC} Server đã được tắt."
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm xóa server
destroy_server() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}             XÓA LAMP SERVER${NC}"
    echo -e "${BLUE}================================================${NC}"
    echo -e "${RED}[WARNING]${NC} Thao tác này sẽ xóa hoàn toàn máy ảo!"
    echo -n "Bạn có chắc chắn muốn xóa? (y/N): "
    read confirm
    
    if [[ $confirm =~ ^[Yy]$ ]]; then
        vagrant destroy -f
        echo -e "${GREEN}[INFO]${NC} Server đã được xóa."
    else
        echo -e "${YELLOW}[INFO]${NC} Hủy bỏ thao tác xóa."
    fi
    
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm kiểm tra trạng thái
status_server() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}           TRẠNG THÁI LAMP SERVER${NC}"
    echo -e "${BLUE}================================================${NC}"
    vagrant status
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm SSH vào server
ssh_server() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}             SSH VÀO SERVER${NC}"
    echo -e "${BLUE}================================================${NC}"
    echo -e "${YELLOW}[INFO]${NC} Đang kết nối SSH..."
    echo -e "${YELLOW}[INFO]${NC} Gõ 'exit' để thoát khỏi SSH"
    vagrant ssh
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm mở website
open_website() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}            MỞ WEBSITE TRONG TRÌNH DUYỆT${NC}"
    echo -e "${BLUE}================================================${NC}"
    echo -e "${YELLOW}[INFO]${NC} Đang mở website..."
    
    # Kiểm tra hệ điều hành và mở trình duyệt
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        open http://localhost:8080
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        # Linux
        if command -v xdg-open &> /dev/null; then
            xdg-open http://localhost:8080
        elif command -v firefox &> /dev/null; then
            firefox http://localhost:8080 &
        elif command -v google-chrome &> /dev/null; then
            google-chrome http://localhost:8080 &
        else
            echo -e "${YELLOW}[INFO]${NC} Vui lòng mở trình duyệt và truy cập: http://localhost:8080"
        fi
    else
        echo -e "${YELLOW}[INFO]${NC} Vui lòng mở trình duyệt và truy cập: http://localhost:8080"
    fi
    
    echo -e "${GREEN}[INFO]${NC} Website: http://localhost:8080"
    echo
    read -p "Nhấn Enter để tiếp tục..."
}

# Hàm main
main() {
    # Kiểm tra yêu cầu hệ thống
    check_requirements
    
    # Vòng lặp menu chính
    while true; do
        show_header
        show_menu
        read choice
        
        case $choice in
            1) start_server ;;
            2) suspend_server ;;
            3) resume_server ;;
            4) reload_server ;;
            5) halt_server ;;
            6) destroy_server ;;
            7) status_server ;;
            8) ssh_server ;;
            9) open_website ;;
            0) 
                echo -e "${BLUE}================================================${NC}"
                echo -e "${BLUE}               CẢM ƠN BẠN ĐÃ SỬ DỤNG!${NC}"
                echo -e "${BLUE}================================================${NC}"
                echo
                exit 0
                ;;
            *) 
                echo -e "${RED}[ERROR]${NC} Lựa chọn không hợp lệ!"
                echo
                read -p "Nhấn Enter để tiếp tục..."
                ;;
        esac
    done
}

# Chạy script
main