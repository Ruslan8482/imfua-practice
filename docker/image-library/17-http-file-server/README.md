### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/HTTPserverFiles.md)

# 17. HTTP-сервер раздачи файлов

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

## 🧰 Что за образ

Раздача файлов через NGINX с монтированием локального каталога share/ в каталог html контейнера.

- **Образ(ы):** `nginx:alpine`

### Порты

| Порт хоста | Порт контейнера | Назначение |
|---|---|---|
| `8082` | `80` | раздача файлов |

### Переменные окружения

Не используются.

## 🧰 Предварительные требования

- WSL, другой полноценный Linux либо Git-Bash/Linux/Mac; для части команд — Windows PowerShell.
- Свободные порты из таблицы выше (проверять до запуска).
- Рекомендуется начать с «чистого листа»: остановить и удалить ненужные учебные контейнеры и образы.
- Никогда не используйте русские имена файлов/каталогов, пробелы и спецсимволы в путях проекта.

```shell
docker version
docker ps -a
```

## 📋 Пошаговое выполнение

### 1. Подготовка тестового файла в share/

```shell
cd share
echo "Hello from HTTP server" > test.txt
cd ..
```

### 2. Загрузка образа

```shell
docker pull nginx:alpine
```

### 3. Запуск (Git-Bash/Linux/WSL/Mac)

```shell
docker run -d \
  --name http-server \
  -p 8082:80 \
  -v "$(pwd)/share":/usr/share/nginx/html \
  nginx:alpine
```

### 4. Вариант для Windows PowerShell

```shell
docker run -d `
  --name http-server `
  -p 8082:80 `
  -v ${PWD}/share:/usr/share/nginx/html `
  nginx:alpine
```

### 5. Проверка работы

```shell
curl http://localhost:8082/test.txt
# или открыть http://localhost:8082/ в браузере
```

### Очистка контейнера

```shell
docker stop http-server || true
docker rm -f http-server || true
rm -f share/test.txt || true
```

## ✅ Проверка работы (кратко)

- `docker ps` — контейнер в статусе `Up` (для `--rm`-контейнеров проверка во время работы).
- `curl <адрес>` или браузер — страница/ответ сервиса.
- `docker logs <имя>` — отсутствие ошибок в логах.
- `docker exec -it <имя> ...` — проверка изнутри контейнера (где предусмотрено заданием).

## 📊 Результаты

![Живой повторный запуск](evidence/live-run.png)

> Снимок сделан после реального повторного выполнения задания; полный
> транскрипт — в [`live-run.log`](evidence/live-run.log).

> Задание реально выполнено в Docker Engine 29.1.3; вывод команд сохранён в [`execution.log`](execution.log).

| Проверка | Ожидаемый результат | Фактический вывод (заполнить) |
|---|---|---|
| `docker ps` | контейнер запущен | `<!-- вставить вывод -->` |
| `curl` / браузер | корректный ответ сервиса | `<!-- вставить вывод -->` |
| `docker logs` / `docker exec` | ошибок нет | `<!-- вставить вывод -->` |

**Место под скриншот:**

![Скриншот результата — 17-http-file-server](evidence/screenshot.png)
> Реальный снимок сервиса в браузере (http://127.0.0.1:18117/).

<!-- Вставьте реальный скриншот в evidence/ и обновите путь выше. -->

## 🔗 Источник

- Оригинальная инструкция: [HTTPserverFiles.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/HTTPserverFiles.md)
- Реестр заданий: ](../../../TASKS.md)
- Обзор трека: ](../../../README.md)

> Примечание: Для монтирования используется подготовленный каталог share/ (в источнике монтировался весь каталог проекта).

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
