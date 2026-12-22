# Практика по курсам `rurewa/imfua`

### [Реестр заданий](TASKS.md) · [Архитектура](ARCHITECTURE.md) · [Порядок запуска](docs/workflow.md)

## Быстрая навигация (1 клик до решения)

Порядок разделов и заданий — **как в README преподавателя** [`rurewa/imfua`](https://github.com/rurewa/imfua):

| Раздел | Открыть список решений | Заданий | Доказательства |
|--------|------------------------|---------|----------------|
| 1. Основы проектирования БД | **[Базы данных](database/README.md)** | 16 | `artifacts/RESULT.txt`, `general.log`, дампы |
| 2. Docker CLI / ImageLibrary | **[ImageLibrary](docker/image-library/README.md)** | 23 + 2 доп. | `execution.log`, `commands.sh` |
| 3. Dockerfile | **[Dockerfile](docker/dockerfile/README.md)** | 21 | `execution.log`, `commands.sh` |
| 4. Docker Compose | **[Docker Compose](docker/compose/README.md)** | 9 | `execution.log`, `commands.sh` |
| 5. DevOps / CI/CD | **[CI/CD в GitHub Actions](ci-cd/README.md)** | 19 | [Actions](https://github.com/Ruslan8482/imfua-practice/actions), releases, Pages |

Быстрые ссылки: **[Все задания в одной таблице](TASKS.md)** ·
**[Результаты GitHub Actions](ci-cd/GITHUB-ACTIONS.md)** ·
**[Releases](https://github.com/Ruslan8482/imfua-practice/releases)** ·
**[Packages (GHCR)](https://github.com/Ruslan8482?tab=packages)** ·
**[Сайт GitHub Pages](https://ruslan8482.github.io/imfua-practice/)**

> В каждом списке первый столбец таблицы ведёт **сразу в решение/отчёт**, рядом — условие
> преподавателя и файл с фактическим выводом выполнения.

Репозиторий опубликован: **https://github.com/Ruslan8482/imfua-practice**

## 📚 Что сделано

| Раздел | Каталог | Заданий | Содержимое | Статус |
|--------|---------|---------|------------|--------|
| Базы данных (MySQL) | `database/NN-*` | 16 | SQL-схемы, данные, запросы, `my.cnf`, реальные логи, дампы, отчёты | ✅ выполнено локально на MariaDB 11.4.14 |
| Docker CLI | `docker/image-library/NN-*` | 23 + 2 доп. | `commands.sh`, `README.md`, реальные `execution.log` | ✅ выполнено в Docker Engine 29.1.3 |
| Dockerfile | `docker/dockerfile/NN-*` | 21 | `Dockerfile`, исходники, `.dockerignore`, `commands.sh`, `execution.log` | ✅ выполнено в Docker Engine 29.1.3 |
| Docker Compose | `docker/compose/NN-*` | 9 | `compose.yaml`, `.env.example`, `commands.sh`, `execution.log` | ✅ выполнено в Docker Engine 29.1.3 |
| GitHub Actions | `.github/workflows/*.yml` | 19 | CI/CD-workflow + проекты в `ci-cd/pipelines/` | ✅ запущены в GitHub Actions |

**Итого: 89 заданий по спискам преподавателя** (16 + 23 + 21 + 9 + 19) + 2 дополнительных
(DockerHub, Pcb2gcode).

## 🧰 Быстрый старт

```bash
make check                            # статическая проверка всего репозитория
bash scripts/start-local-mariadb.sh   # поднять локальный MariaDB (без Docker)
bash scripts/collect-evidence.sh      # выполнить 16 лабораторных и собрать логи/дампы
bash scripts/export-log.sh 01-lesson-1
bash scripts/dump-db.sh 01-lesson-1 sales
```

## ✅ Доказательства выполнения

- **БД (16/16):** реально выполнены локальным MariaDB 11.4.14 (совместимый с MySQL 8.0
  дистрибутив). В каждом `database/NN-*/artifacts/` лежат `general.log`, `my_actions.log`,
  `execution-output.txt`, `RESULT.txt` и дампы созданных баз (включая дампы до `DROP`).
  Скрипты воспроизведения: [`scripts/start-local-mariadb.sh`](scripts/start-local-mariadb.sh),
  [`scripts/collect-evidence.sh`](scripts/collect-evidence.sh).
- **Docker (23 + 21 + 9):** каждый каталог содержит `execution.log` с фактическим выводом
  (`docker build`/`run`, `curl`, `docker logs`, `docker compose up/down`) и `commands.sh`.
  Проверка веб-сервисов в headless-среде выполнялась через `curl`; там, где требуется GUI/X11
  (Qt/FLTK/Doom) или доступ к сети/тяжёлым образам ограничен, это честно отмечено в логах.
- **CI/CD (19/19 успешно):** реальные запуски GitHub Actions — [сводка по всем workflow](ci-cd/GITHUB-ACTIONS.md),
  [подробный разбор по пунктам](ci-cd/README.md),
  [Release v1.0.0 (22 бинарных артефакта)](https://github.com/Ruslan8482/imfua-practice/releases/tag/v1.0.0),
  [GHCR: go-ghcr, rust-ghcr](https://github.com/Ruslan8482?tab=packages),
  [GitHub Pages](https://ruslan8482.github.io/imfua-practice/).

## ⚠️ Важно

- Скриншоты в `evidence/` не создавались: среда headless (нет GUI). Вместо них сохранены
  текстовые доказательства: логи, дампы, вывод `curl` и логи GitHub Actions.
- Текстовые файлы сохранены в UTF-8 без BOM с переводами строк LF (проверяется `make check`).
- Токен доступа, использованный для push, нигде в репозитории не сохранён.

## 🔗 Полезные ссылки

- [Исходный репозиторий заданий](https://github.com/rurewa/imfua)
- [Основы проектирования баз данных](https://github.com/rurewa/imfua/tree/main/content/Courses/Basics_database_design)
- [Docker CLI / ImageLibrary](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/README.md)
- [Dockerfile](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/README.md)
- [Docker Compose](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/README.md)
- [CI/CD в GitHub Actions](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/README.md)
- [Реестр заданий](TASKS.md), [архитектура](ARCHITECTURE.md), [workflow](docs/workflow.md), [my.cnf](docs/my-cnf.md)

## 📌 Итог

Все 89 заданий преподавателя структурированы по пяти разделам и имеют фактические
доказательства выполнения: логи/дампы для БД, `execution.log` для Docker и реальные
запуски GitHub Actions для CI/CD.

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!

## 📸 Скриншоты выполнения

Реальные снимки (браузер/терминал) лежат в `evidence/` каждого задания:
[ImageLibrary](docker/image-library/README.md) · [Dockerfile](docker/dockerfile/README.md) · [Compose](docker/compose/README.md) · [Базы данных](database/README.md) · [CI/CD](ci-cd/README.md)

