FROM ubuntu:22.04

# Установка зависимостей
RUN apt-get update && apt-get install -y \
    build-essential \
    libssl-dev \
    zlib1g-dev \
    wget \
    xxd \
    git

# Клонируем MTProxy
RUN git clone https://github.com/TelegramMessenger/MTProxy.git /app
WORKDIR /app

# Сборка
RUN make

# Порт
EXPOSE 443

# Переменные окружения
ENV MT_SECRET "0123456789abcdef0123456789abcdef"
ENV PORT 443
ENV THREADS 1

# Запуск
CMD ["./objs/bin/mtproto-proxy", "-u", "nobody", "-p", "443", "-H", "443", "-S", "0123456789abcdef0123456789abcdef", "-M", "1"]
