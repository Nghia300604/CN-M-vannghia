@echo off
echo ================================================
echo           LAMP Server - Khoi dong nhanh
echo ================================================
echo.

:: Kiem tra Vagrant da duoc cai dat chua
vagrant --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Vagrant chua duoc cai dat!
    echo Vui long tai va cai dat Vagrant tu: https://www.vagrantup.com/downloads
    pause
    exit /b 1
)

:: Kiem tra VirtualBox da duoc cai dat chua
vboxmanage --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] VirtualBox chua duoc cai dat!
    echo Vui long tai va cai dat VirtualBox tu: https://www.virtualbox.org/wiki/Downloads
    pause
    exit /b 1
)

echo [INFO] Kiem tra cac yeu cau he thong... OK
echo.

:: Hien thi menu
:menu
echo ================================================
echo                    MENU CHINH
echo ================================================
echo 1. Khoi dong LAMP Server (vagrant up)
echo 2. Tam dung LAMP Server (vagrant suspend)
echo 3. Tiep tuc LAMP Server (vagrant resume)
echo 4. Khoi dong lai LAMP Server (vagrant reload)
echo 5. Tat LAMP Server (vagrant halt)
echo 6. Xoa LAMP Server (vagrant destroy)
echo 7. Kiem tra trang thai (vagrant status)
echo 8. SSH vao server (vagrant ssh)
echo 9. Mo website trong trinh duyet
echo 0. Thoat
echo ================================================
set /p choice="Chon tuy chon (0-9): "

if "%choice%"=="1" goto start_server
if "%choice%"=="2" goto suspend_server
if "%choice%"=="3" goto resume_server
if "%choice%"=="4" goto reload_server
if "%choice%"=="5" goto halt_server
if "%choice%"=="6" goto destroy_server
if "%choice%"=="7" goto status_server
if "%choice%"=="8" goto ssh_server
if "%choice%"=="9" goto open_website
if "%choice%"=="0" goto exit

echo [ERROR] Lua chon khong hop le!
echo.
goto menu

:start_server
echo ================================================
echo           KHOI DONG LAMP SERVER
echo ================================================
echo [INFO] Dang khoi dong server... (Co the mat 5-10 phut)
echo [INFO] Vui long doi...
vagrant up
if %errorlevel% equ 0 (
    echo.
    echo [SUCCESS] Server da khoi dong thanh cong!
    echo.
    echo Truy cap website tai:
    echo - Trang chu: http://localhost:8080
    echo - PHP Info: http://localhost:8080/info.php
    echo - phpMyAdmin: http://localhost:8080/phpmyadmin
    echo - Demo Database: http://localhost:8080/demo.php
    echo.
) else (
    echo [ERROR] Co loi xay ra khi khoi dong server!
)
echo.
pause
goto menu

:suspend_server
echo ================================================
echo            TAM DUNG LAMP SERVER
echo ================================================
vagrant suspend
echo [INFO] Server da duoc tam dung.
echo.
pause
goto menu

:resume_server
echo ================================================
echo           TIEP TUC LAMP SERVER
echo ================================================
vagrant resume
echo [INFO] Server da duoc tiep tuc.
echo.
pause
goto menu

:reload_server
echo ================================================
echo          KHOI DONG LAI LAMP SERVER
echo ================================================
vagrant reload
echo [INFO] Server da duoc khoi dong lai.
echo.
pause
goto menu

:halt_server
echo ================================================
echo             TAT LAMP SERVER
echo ================================================
vagrant halt
echo [INFO] Server da duoc tat.
echo.
pause
goto menu

:destroy_server
echo ================================================
echo             XOA LAMP SERVER
echo ================================================
echo [WARNING] Thao tac nay se xoa hoan toan may ao!
set /p confirm="Ban co chac chan muon xoa? (y/N): "
if /i "%confirm%"=="y" (
    vagrant destroy -f
    echo [INFO] Server da duoc xoa.
) else (
    echo [INFO] Huy bo thao tac xoa.
)
echo.
pause
goto menu

:status_server
echo ================================================
echo           TRANG THAI LAMP SERVER
echo ================================================
vagrant status
echo.
pause
goto menu

:ssh_server
echo ================================================
echo             SSH VAO SERVER
echo ================================================
echo [INFO] Dang ket noi SSH...
echo [INFO] Gõ 'exit' de thoat khoi SSH
vagrant ssh
echo.
pause
goto menu

:open_website
echo ================================================
echo            MO WEBSITE TRONG TRINH DUYET
echo ================================================
echo [INFO] Dang mo website...
start http://localhost:8080
echo [INFO] Website da duoc mo trong trinh duyet mac dinh.
echo.
pause
goto menu

:exit
echo ================================================
echo               CAM ON BAN DA SU DUNG!
echo ================================================
echo.
pause
exit /b 0