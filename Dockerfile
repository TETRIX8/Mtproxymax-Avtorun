FROM ubuntu:22.04

# Установка необходимых зависимостей
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    python3 \
    python3-pip \
    sshpass \
    iproute2 \
    iptables \
    procps \
    && rm -rf /var/lib/apt/lists/*

# Создание рабочих директорий
WORKDIR /opt/mtproxymax
RUN mkdir -p /opt/mtproxymax/relay_stats

# Копирование скриптов и бинарников
# В реальном сценарии мы скачиваем mtproxymax или копируем его
# Для этого контейнера мы будем использовать установщик mtproxymax
COPY scripts/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Экспонируем порты (стандартный порт mtproxymax 5443)
EXPOSE 5443

ENTRYPOINT ["/entrypoint.sh"]
