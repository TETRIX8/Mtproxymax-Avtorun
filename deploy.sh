#!/bin/bash
set -e

# Проверка наличия Docker и Docker Compose
if ! command -v docker &> /dev/null; then
    echo "Docker not found. Installing Docker..."
    curl -fsSL https://get.docker.com | sh
fi

if ! command -v docker-compose &> /dev/null; then
    echo "Docker Compose not found. Installing Docker Compose..."
    sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
fi

# Клонирование репозитория, если папка не существует
REPO_URL="https://github.com/TETRIX8/Mtproxymax-Avtorun.git"
PROJECT_DIR="Mtproxymax-Avtorun"

if [ ! -d "$PROJECT_DIR" ]; then
    echo "Cloning repository..."
    git clone "$REPO_URL" "$PROJECT_DIR"
fi

cd "$PROJECT_DIR"

# Сборка и запуск контейнера
echo "Building and starting mtproxymax container..."
docker-compose up -d --build

echo "MTProxyMax has been deployed successfully!"
docker ps | grep mtproxymax
