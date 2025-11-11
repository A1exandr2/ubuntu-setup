#!/bin/bash

set -e

echo " 1. Обновление списков пакетов "
sudo apt update && sudo apt upgrade -y

echo " 2. Установка базовых утилит и инструментов мониторинга "
sudo apt install -y htop iotop nethogs jq git rsync curl wget snap build-essential python3-pip 

echo " 3. Установка Glances (через apt) "
sudo apt install glances -y
if  dpkg -s gnome-session >/dev/null 2>&1; then
	echo " Графическая оболочка найдена!! Устанавливаем GUI-приложения "
	
	echo " 4. Удаление стандартного FireFox (потом установим Chrome) "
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
	echo " Графической оболочки нету!!! Пропускаем установку GUI-приложений "
fi

echo " 9. Установка Docker "
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
rm get-docker.sh

echo " 10. Добавляем нашего пользователя в группу Docker, чтобы постоянно не писать sudo при его использовании"
sudo usermod -aG docker $USER
echo " ЧТОБЫ ИЗМЕНЕНИЯ ДЛЯ DOCKER ВСТУПИЛИ В СИЛУ, НУЖНО ВЫЙТИ И СНОВА ВОЙТИ НА СЕРВЕР"

echo " Установка завершена!! Поздравляю!"
