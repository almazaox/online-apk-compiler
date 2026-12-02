
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Системные зависимости
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-dev \
    openjdk-17-jdk \
    wget \
    curl \
    unzip \
    git \
    bash \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Копирование и установка Python-зависимостей
COPY requirements.txt .

RUN python3 -m pip install --no-cache-dir -r requirements.txt

# Копирование проекта
COPY . .

# Права на запуск
RUN chmod +x android_sdk_tools_installer.sh

# Запуск
CMD ["bash", "-c", "bash android_sdk_tools_installer.sh && python3 apk_installer_script.py"]
