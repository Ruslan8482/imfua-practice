### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Node.jsForJS.md)

# 13. Node.js для JavaScript

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

## 🧰 Что за образ

Запуск JavaScript-кода через Node.js в контейнере: REPL, отдельный файл index.js и однострочный вариант node -e.

- **Образ(ы):** `node:alpine`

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
docker pull node:alpine
```

### 2. Запуск Node.js REPL

```shell
docker run -it --rm node:alpine node
console.log('Hello from Docker!');
.exit
```

### 3. Запуск файла index.js из каталога задания

```shell
docker run --rm -v "$(pwd)":/app -w /app node:alpine node index.js
```

### 4. Однострочный вариант из источника

```shell
docker run --rm node:alpine node -e "console.log('Hello')"
```

### Очистка контейнера

```shell
docker stop node-js || true
docker rm -f node-js || true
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

![Скриншот результата — 13-node-js](evidence/screenshot.png)
> Реальный снимок вывода команд (`docker/image-library/13-node-js/execution.log`).

<!-- Вставьте реальный скриншот в evidence/ и обновите путь выше. -->

## 🔗 Источник

- Оригинальная инструкция: [Node.jsForJS.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Node.jsForJS.md)
- Реестр заданий: ](../../../TASKS.md)
- Обзор трека: ](../../../README.md)

> Примечание: Добавлен запуск подготовленного файла index.js (в источнике использовался только REPL и node -e).

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
