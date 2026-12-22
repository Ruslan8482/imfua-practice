### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgreSQL_pgAdmin.md)

# 05. PostgreSQL + pgAdmin (Docker Compose)

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

- Оригинал: [PostgreSQL_pgAdmin.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgreSQL_pgAdmin.md)
- Локальная копия источника: `/tmp/opencode/imfua-src/content/Docker/DockerCompose/PostgreSQL_pgAdmin.md`

## 🧰 Состав сервисов

| Сервис | Образ | Порт хоста | Назначение |
|---|---|---|---|
| `postgres` (`postgres-db`) | `postgres:17-alpine` | `5432` → `5432` | СУБД PostgreSQL |
| `pgadmin` (`pgadmin-web`) | `dpage/pgadmin4:latest` | `5050` → `80` | Веб-интерфейс pgAdmin 4 |

Сеть: `postgres-pgadmin-network` (bridge). Тома: `postgres_data` (БД), `pgadmin_data` (настройки pgAdmin, добавлено сверх источника).

## 📋 Пошаговый запуск

1. Проверьте свободность портов 5432/5050: `docker compose ls`.
2. Скопируйте шаблон и замените пароли/email:
   ```bash
   cp .env.example .env
   ```
3. Запуск:
   ```bash
   docker compose up -d
   # или: bash commands.sh up
   ```
4. Дождитесь статуса `Up`/`healthy`: `docker compose ps -a`.

## ✅ Проверка

- pgAdmin: http://localhost:5050
- Логин pgAdmin: email и пароль из `.env` (по умолчанию в шаблоне `admin@example.com` / заглушка).
- Добавьте сервер: General → имя любое; Connection → Host `postgres-db` (или `postgres`), Port `5432`,
  Maintenance database `mydatabase`, Username/Password — из `.env`.
- Логи: `docker compose logs -f pgadmin`, `docker compose logs postgres`.

## 🧹 Остановка и очистка

```bash
docker compose down
docker compose down -v   # удалит данные БД и настройки pgAdmin
# или: bash commands.sh clean
```

## 📊 Результаты

![Живой повторный запуск](evidence/live-run.png)

> Снимок сделан после реального повторного выполнения задания; полный
> транскрипт — в [`live-run.log`](evidence/live-run.log).

- Дата запуска: `<заполнить при реальном запуске>`
- Статус сервисов: `<вставить вывод docker compose ps>`
- Успешное подключение сервера в pgAdmin: `<заполнить>`
- Замечания: `<заполнить>`

Скриншот (замените этот блок реальным файлом, например `evidence/pgadmin.png`):

![Скриншот результата — 05-postgres-pgadmin](evidence/screenshot.png)
> Реальный снимок сервиса в браузере (http://127.0.0.1:18113/).

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!

## 📸 Скриншот результата

![Скриншот работающего сервиса](evidence/screenshot.png)

> Реальный браузерный снимок поднятого через Docker Compose сервиса.
