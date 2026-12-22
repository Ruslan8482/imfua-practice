### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Apache+StaticSite.md)

# 07. Статический сайт на Apache

> ✅ **Выполнено:** фактический вывод выполнения сохранён в [`execution.log`](execution.log),
> команды воспроизведения — в [`commands.sh`](commands.sh).

## 🧰 Что за образ

Раздача статического сайта с монтированием каталога хоста в Apache. Файл site/index.html редактируется на хосте, а не внутри контейнера.

- **Образ(ы):** `httpd:alpine`

### Порты

| Порт хоста | Порт контейнера | Назначение |
|---|---|---|
| `8081` | `80` | статический сайт |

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

### 1. Подготовка каталога сайта

```shell
# каталог site/ и файл site/index.html уже созданы в этом задании
cd site
ls -la
# при необходимости: echo '<h1>Hello Docker!</h1>' > index.html
```

### 2. Проверка порта и запуск с монтированием (Git-Bash/Linux/WSL/Mac)

```shell
netstat -tuln | grep :8081 || true
docker pull httpd:alpine
docker run -d \
  --name my-apache-site \
  -p 8081:80 \
  -v "$(pwd)":/usr/local/apache2/htdocs \
  httpd:alpine
```

### 3. Вариант для Windows PowerShell

```shell
docker run -d `
  --name my-apache-site `
  -p 8081:80 `
  -v ${PWD}:/usr/local/apache2/htdocs `
  httpd:alpine
```

### 4. Проверка работы

```shell
curl http://localhost:8081/
# или открыть http://localhost:8081 в браузере (Ctrl+R / Ctrl+Shift+R при кэше)
```

### 5. Изменение содержимого

```text
Отредактируйте site/index.html в VS Code на хосте и обновите страницу в браузере.
```

### Очистка контейнера

```shell
docker stop my-apache-site || true
docker rm -f my-apache-site || true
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

![Скриншот результата — 07-apache-static-site](evidence/screenshot.png)
> Реальный снимок сервиса в браузере (http://127.0.0.1:18116/).

<!-- Вставьте реальный скриншот в evidence/ и обновите путь выше. -->

## 🔗 Источник

- Оригинальная инструкция: [Apache+StaticSite.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Apache+StaticSite.md)
- Реестр заданий: ](../../../TASKS.md)
- Обзор трека: ](../../../README.md)

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
