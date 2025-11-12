#!/bin/bash

set -e

echo " 1. Начало: Обновление системы и установка общих пакетов "
sudo apt update
sudo apt upgrade -y

echo " 2. Установка базовых утилит и инструментов DevOps (CLI) "
sudo apt install -y htop iotop nethogs jq git rsync curl wget snap build-essential python3-pip

echo " 3. Установка Glances (монитор системы) "
sudo apt install glances -y

if dpkg -l xserver-xorg-core >/dev/null 2>&1; then
    IS_GUI=true
    echo " Определено: Обнаружен xserver-xorg-core. Система является Десктопом. "
else
    IS_GUI=false
    echo " Определено: xserver-xorg-core отсутствует. Система является Сервером. "
fi

if ! $IS_GUI; then
    if systemctl get-default | grep -q 'graphical.target'; then
        echo " ВНИМАНИЕ: Обнаружена ошибочная конфигурация Systemd. АВТОИСПРАВЛЕНИЕ: set-default multi-user.target. "
        sudo systemctl set-default multi-user.target
    fi
fi

if $IS_GUI; then
    echo "--- Графическая оболочка ОБНАРУЖЕНА. Установка GUI-приложений и удаление Firefox. ---"
    
    echo " 4. Удаление стандартного Firefox "
    sudo snap remove firefox

    echo " 5. Установка onlyoffice "
    sudo snap install onlyoffice-desktopeditors

    echo " 6. Установка telegram "
    sudo snap install telegram-desktop

    echo " 7. Установка VS code "
    sudo snap install code --classic

    echo " 8. Установка Chrome "
    wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
    sudo dpkg -i google-chrome-stable_current_amd64.deb
    sudo apt install --fix-broken -y
    rm google-chrome-stable_current_amd64.deb

else
    echo " Система настроена на режим CLI. Пропускаем установку GUI-приложений. "
fi

echo " 9. Установка Docker "
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
rm get-docker.sh

echo " 10. Настройка Docker "
sudo usermod -aG docker $USER
echo " ЧТОБЫ ИЗМЕНЕНИЯ ДЛЯ DOCKER ВСТУПИЛИ В СИЛУ, НУЖНО ВЫЙТИ И СНОВА ВОЙТИ В СИСТЕМУ (SSH или GUI)"

echo "--- Установка завершена!! Поздравляю! ---"