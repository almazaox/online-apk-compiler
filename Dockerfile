
FROM python:3.11-slim

WORKDIR /app

# Установка системных зависимостей
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    bash \
    git \
    curl \
    ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Копирование зависимостей
COPY requirements.txt .

# Установка Python-библиотек
RUN pip install --no-cache-dir -r requirements.txt

# Копирование проекта
COPY . .

# Разрешение запуска скрипта
RUN chmod +x docker_run_sript.sh

# Запуск приложения
CMD ["bash", "./docker_run_sript.sh"]
