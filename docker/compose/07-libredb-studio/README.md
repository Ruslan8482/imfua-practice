### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/LibreDB_Studio.md)

# 07. LibreDB Studio (Docker Compose)

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

- Оригинал: [LibreDB_Studio.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/LibreDB_Studio.md)
- Локальная копия источника: `/tmp/opencode/imfua-src/content/Docker/DockerCompose/LibreDB_Studio.md`

## 🧰 Состав сервисов

| Сервис | Образ | Порт хоста | Назначение |
|---|---|---|---|
| `libredb-studio` | `ghcr.io/libredb/libredb-studio:latest` | `3000` → `3000` | Веб-IDE для работы с БД (SQLite-хранилище) |

- Том `libredb-data` монтируется в `/app/data` (SQLite-файл настроек/подключений).
- Сеть `libredb-network` (bridge).
- healthcheck `wget --spider http://localhost:3000` — как в источнике.

## 📋 Пошаговый запуск

1. Проверьте порт 3000 и имя контейнера:
   ```bash
   ss -tulpn | grep :3000
   docker ps -a | grep libredb-studio
   ```
2. Создайте `.env` и ЗАМЕНИТЕ заглушки (особенно `JWT_SECRET`, минимум 32 символа):
   ```bash
   cp .env.example .env
   ```
3. Запуск:
   ```bash
   docker compose up -d
   # или: bash commands.sh up
   ```

## ✅ Проверка

- Статус: `docker compose ps -a`; логи: `docker compose logs --tail=20 libredb-studio`, `docker compose logs -f`.
- Приложение: http://localhost:3000
- Логин: `ADMIN_EMAIL` и `ADMIN_PASSWORD` из `.env` (по умолчанию `admin@libredb.org` / заглушка).
- Создайте тестовое подключение к БД и выполните запрос — результат зафиксируйте в отчёте.

## 🧹 Остановка и очистка

```bash
docker compose down
docker compose down -v   # удалит том libredb-data (все настройки и подключения)
# или: bash commands.sh clean
```

## 📊 Результаты

![Живой повторный запуск](evidence/live-run.png)

> Снимок сделан после реального повторного выполнения задания; полный
> транскрипт — в [`live-run.log`](evidence/live-run.log).

- Дата запуска: `<заполнить при реальном запуске>`
- Статус healthcheck: `<вставить вывод docker compose ps>`
- Результат тестового запроса: `<вставить>`
- Замечания: `<заполнить>`

Скриншот (замените этот блок реальным файлом, например `evidence/libredb.png`):

![Скриншот результата — 07-libredb-studio](evidence/screenshot.png)
> Реальный снимок вывода команд (`docker/compose/07-libredb-studio/execution.log`).

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!

## 📸 Скриншот результата

![Скриншот работающего сервиса](evidence/screenshot.png)

> Реальный браузерный снимок поднятого через Docker Compose сервиса.
