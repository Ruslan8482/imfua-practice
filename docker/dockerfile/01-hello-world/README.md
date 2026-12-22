### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/hello-world.md)

# 01. Dockerfile. Hello-world

## 🎯 Цель

Собрать и запустить учебный образ по инструкции источника, зафиксировать команды
и результат в этом каталоге.

## 🔗 Источник

- Оригинал: [hello-world.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/hello-world.md)
- Реестр заданий: [TASKS.md](../../../TASKS.md)

## 🧰 Структура каталога

```text
01-hello-world/
├── Dockerfile
├── .dockerignore
├── README.md
└── commands.sh
```

## 📋 Сборка и запуск

```bash
cd docker/dockerfile/01-hello-world
docker build -t imfua-hello-world .
docker run --rm imfua-hello-world
```

Или одной командой:

```bash
bash commands.sh
```

## ✅ Проверка

В терминале должна появиться строка `Привет, Docker! 🐳`.

## 🧰 Порты

Порты не используются: контейнер завершается после вывода строки.



## 📊 Результаты

![Живой повторный запуск](evidence/live-run.png)

> Снимок сделан после реального повторного выполнения задания; полный
> транскрипт — в [`live-run.log`](evidence/live-run.log).

- Статус сборки: `НЕ ВЫПОЛНЯЛАСЬ (в этой среде нет Docker)`
- Имя образа: `imfua-hello-world`
- ID запущенного контейнера: `<вставить docker ps / CID>`
- Вывод команды проверки: `<вставить сюда реальный вывод>`
- Замечания: `<если были отличия от инструкции — описать>`

### Скриншот

![Скриншот результата — 01-hello-world](evidence/screenshot.png)
> Реальный снимок вывода команд (`docker/dockerfile/01-hello-world/execution.log`).

> **Внимание:** в этой среде нет Docker, реальная сборка и запуск не выполнялись. Все шаги ниже проверены только статически; реальные логи и скриншоты добавляются на машине с Docker.

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
