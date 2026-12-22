### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/DockerHub.md)

# 01. DockerHub — поиск и загрузка готовых образов

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

## 🧰 Что за образ

Знакомство с публичным реестром Docker Hub: поиск образа, просмотр метаданных, загрузка и запуск готового образа.

- **Образ(ы):** `hello-world (демо), nginx:alpine (пример поиска)`

### Порты

| Порт хоста | Порт контейнера | Назначение |
|---|---|---|
| `80` | `80` | демонстрационный NGINX (опционально) |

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

### 1. Проверка Docker

```shell
docker version
docker ps -a
```

### 2. Поиск образа в Docker Hub

```shell
docker search nginx
```

### 3. Загрузка образа (pull)

```shell
docker pull hello-world
```

### 4. Запуск демо-образа

```shell
docker run --rm hello-world
```

### 5. Просмотр загруженных образов и метаданных

```shell
docker images
docker inspect hello-world
```

### 6. Пример запуска веб-сервера из образа с Docker Hub

```shell
docker run -d --name my-nginx -p 80:80 nginx:alpine
docker ps
curl http://localhost/
```

### 7. Заход в контейнер (exec)

```shell
docker exec -it my-nginx /bin/sh
uname -a
cat /etc/os-release
exit
```

### Очистка контейнера

```shell
docker stop my-nginx || true
docker rm -f my-nginx || true
docker rmi hello-world || true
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

![Скриншот результата — 01-dockerhub](evidence/screenshot.png)
> Реальный снимок вывода команд (`docker/image-library/01-dockerhub/execution.log`).

<!-- Вставьте реальный скриншот в evidence/ и обновите путь выше. -->

## 🔗 Источник

- Оригинальная инструкция: [DockerHub.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/DockerHub.md)
- Реестр заданий: ](../../../TASKS.md)
- Обзор трека: ](../../../README.md)

> Примечание: Исходный файл DockerHub.md отсутствует в локальной копии источника; содержание восстановлено по оглавлению исходного README.md и этапам из Nginx.md.

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
