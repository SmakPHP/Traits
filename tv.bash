# Allwiner H313 X96Q v5.1
# Armbian unofficial 24.11

#
# Отправка файла
# curl -F "file=@/data/name.log" https://y2be.ru/add/up.php
#

# Временное сохраниние
# crontab -e                 (не используется)
# 15 * * * * cp /boot/armbianEnv.txt && reboot

# Разрешениея: 3840 x 2160, 1920 x 1080 p60
# При старте видеодрайвера DRM сам запрашивает 
# максимальное разрешение монитора EDID
# HiDPI высокая плотность пикселей

# HDMI информация (текущее, все допустимые)
cat /sys/class/graphics/fb0/virtual_size
cat /sys/class/drm/card*-HDMI-A-1/modes

# Установка разрешения 
# UTF-8 > Combined - Latin > TerminusBold > 14x28
dpkg-reconfigure console-setup



# Установка Debian на Windows
# Приложение + Образ
wsl -d Debian
wsl -l -v
wsl --install -d Debian

# Проводник (Win + E)
# Linux -> Debian -> home -> Trait
# \\wsl$\Debian\home



# Список драйверов
lsmod

# Отключение
echo "blacklist uwe5622_bsp_sdio" >> /etc/modprobe.d/blacklist-wifi.conf
echo "blacklist sprdwl_ng" >> /etc/modprobe.d/blacklist-wifi.conf
echo "blacklist sprdbt_tty" >> /etc/modprobe.d/blacklist-wifi.conf
echo "blacklist xradio_wlan" >> /etc/modprobe.d/blacklist-wifi.conf
reboot
# Либо второй вариант
# install ... /bin/true
# Перехватывает любую попытку загрузки драйвера и делает вид,  
# что он успешно запущен, ничего не загружая в память.

# Драйвера Wi-Fi
# sprdwl_ng — основной драйвер Wi-Fi.
# sprdbt_tty — драйвер Bluetooth для этого же чипа.
# uwe5622_bsp_sdio — базовый модуль отключит и Wi-Fi, и Bluetooth на аппаратном уровне
# xradio_wlan — дополнительный модуль Wi-Fi Allwinner, который также висит в памяти.

