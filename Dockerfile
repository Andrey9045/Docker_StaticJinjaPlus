FROM ubuntu:22.04
ARG VERSION=latest
ARG CHECKSUM=""
#Отключениие вовпросов во время установки
ENV DEBIAN_FRONTEND=noninteractive
# Установка
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    python3-venv \
    git \
    curl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
# Создание рабочей папки внутри контейнера
WORKDIR /app
RUN curl -L https://github.com/MrDave/StaticJinjaPlus/archive/refs/tags/${VERSION}.tar.gz -o /tmp/archive.tar.gz && \
    echo "${CHECKSUM} /tmp/archive.tar.gz" | sha256sum -c - && \
    tar -xz -C /tmp -f /tmp/archive.tar.gz && \
    mv /tmp/StaticJinjaPlus-${VERSION}/* /app/

#Создаю виртуальное окр.
RUN python3 -m venv /opt/env

#Установка зависимостей
RUN /opt/env/bin/pip install --no-cache-dir -r requirements.txt


#Запуск команды при запуске контейнера
CMD ["/opt/env/bin/python", "main.py"]


