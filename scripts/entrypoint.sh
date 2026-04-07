#!/bin/bash
set -e

# Проверка наличия mtproxymax, если нет - установка
if [ ! -f "/usr/local/bin/mtproxymax" ]; then
    echo "Installing mtproxymax..."
    # Используем официальный установщик mtproxymax
    curl -sL https://raw.githubusercontent.com/max-m-p/mtproxymax/master/install.sh | bash -s -- --non-interactive
fi

# Запуск mtproxymax в фоновом режиме
# Мы используем tail -f /dev/null чтобы контейнер не завершался
echo "Starting mtproxymax..."
/usr/local/bin/mtproxymax start

# Ожидание логов или просто бесконечный цикл
echo "MTProxyMax is running."
tail -f /dev/null
