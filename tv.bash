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
