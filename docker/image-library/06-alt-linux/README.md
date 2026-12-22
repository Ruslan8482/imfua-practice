### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/AltInDocker.md)

# 06. Alt Linux в Docker

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

## 🧰 Что за образ

Запуск временного интерактивного контейнера с дистрибутивом ALT Linux и установка утилиты fastfetch.

- **Образ(ы):** `alt:sisyphus`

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

### 1. Загрузка готового образа

```shell
docker pull alt:sisyphus
```

### 2. Запуск и вход в контейнер (--rm — автоудаление после выхода)

```shell
docker run -ti --rm --name alt alt:sisyphus /bin/bash
```

### 3. Установка и запуск Fastfetch

```shell
apt-get update && apt-get install fastfetch
fastfetch
```

### 4. Выход из контейнера

```shell
exit
```

### 5. Проверка результата

```shell
docker images alt
docker ps -a
```

### Очистка контейнера

```shell
docker stop alt || true
docker rm -f alt || true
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

![Скриншот результата — 06-alt-linux](evidence/screenshot.png)
> Реальный снимок вывода команд (`docker/image-library/06-alt-linux/execution.log`).

<!-- Вставьте реальный скриншот в evidence/ и обновите путь выше. -->

## 🔗 Источник

- Оригинальная инструкция: [AltInDocker.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/AltInDocker.md)
- Реестр заданий: ](../../../TASKS.md)
- Обзор трека: ](../../../README.md)

> Примечание: В исходном README.md ссылка на AltInDocker.md указана дважды (п. 6 и п. 23); создан один каталог 06-alt-linux, как и в реестре TASKS.md.

### Полезные ссылки

- https://hub.docker.com/_/alt/
- https://github.com/alt-cloud/docker-brew-alt/blob/p10/x86_64/Dockerfile
- https://github.com/sibsau/docker-alt/blob/master/README.md

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
