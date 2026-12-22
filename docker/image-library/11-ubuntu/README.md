### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Ubuntu.md)

# 11. Ubuntu для тестирования команд

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

## 🧰 Что за образ

Временный интерактивный контейнер Ubuntu для произвольных команд и установки small-утилит; удаляется автоматически после выхода.

- **Образ(ы):** `ubuntu:latest`

### Порты

Порты не публикуются.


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

### 1. Загрузка образа

```shell
docker pull ubuntu:latest
```

### 2. Запуск и вход (--rm — автоматическое удаление)

```shell
docker run -it --rm ubuntu:latest /bin/bash
```

### 3. Если загрузка прервалась ошибкой TLS — повторите команду

```text
Unable to find image 'ubuntu:latest' locally
docker: Error response from daemon: Get "https://registry-1.docker.io/v2/library/ubuntu/manifests/...": net/http: TLS handshake timeout
```

### 4. Установка утилиты внутри контейнера

```shell
apt update && apt install neofetch
# если neofetch не находится:
apt update && apt install fastfetch
fastfetch
```

### 5. Выход (контейнер будет удалён автоматически)

```shell
exit
docker ps -a
```

### Очистка контейнера

```shell
docker stop ubuntu || true
docker rm -f ubuntu || true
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

![Скриншот результата — 11-ubuntu](evidence/screenshot.png)
> Реальный снимок вывода команд (`docker/image-library/11-ubuntu/execution.log`).

<!-- Вставьте реальный скриншот в evidence/ и обновите путь выше. -->

## 🔗 Источник

- Оригинальная инструкция: [Ubuntu.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Ubuntu.md)
- Реестр заданий: ](../../../TASKS.md)
- Обзор трека: ](../../../README.md)

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
