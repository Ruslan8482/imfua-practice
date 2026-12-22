### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/MongoDB.md)

# 15. MongoDB (NoSQL)

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

## 🧰 Что за образ

Запуск MongoDB и выполнение базовых операций с документами через mongosh.

- **Образ(ы):** `mongo:latest`

### Порты

| Порт хоста | Порт контейнера | Назначение |
|---|---|---|
| `27017` | `27017` | MongoDB |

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
docker pull mongo:latest
```

### 2. Запуск в Git-Bash/Linux/WSL/Mac

```shell
docker run -d \
  --name my-mongo \
  -p 27017:27017 \
  mongo:latest
```

### 3. Вариант для Windows PowerShell

```shell
docker run -d `
  --name my-mongo `
  -p 27017:27017 `
  mongo:latest
```

### 4. Подключение через mongosh

```shell
docker exec -it my-mongo mongosh
```

### 5. Проверка работы: операции с документами

```text
show dbs
use myapp
db.users.insertOne({ name: "Иван", age: 30, city: "Москва" })
db.users.find()
db.users.find({ age: { $gt: 25 } })
db.users.updateOne({ name: "Иван" }, { $set: { age: 31 } })
db.users.deleteOne({ name: "Иван" })
show collections
exit
```

### Очистка контейнера

```shell
docker stop my-mongo || true
docker rm -f my-mongo || true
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

![Скриншот результата — 15-mongodb](evidence/screenshot.png)
> Реальный снимок вывода команд (`docker/image-library/15-mongodb/execution.log`).

<!-- Вставьте реальный скриншот в evidence/ и обновите путь выше. -->

## 🔗 Источник

- Оригинальная инструкция: [MongoDB.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/MongoDB.md)
- Реестр заданий: ](../../../TASKS.md)
- Обзор трека: ](../../../README.md)

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
