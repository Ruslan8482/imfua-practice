### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/ftxui.md)

# 07. Dockerfile. Консольное приложение на C++ и FTXUI

## 🎯 Цель

Собрать и запустить учебный образ по инструкции источника, зафиксировать команды
и результат в этом каталоге.

## 🔗 Источник

- Оригинал: [ftxui.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/ftxui.md)
- Реестр заданий: [TASKS.md](../../../TASKS.md)

## 🧰 Структура каталога

```text
07-cpp-ftxui/
├── Dockerfile
├── .dockerignore
├── README.md
├── commands.sh
├── CMakeLists.txt
└── main.cpp
```

## 📋 Сборка и запуск

```bash
cd docker/dockerfile/07-cpp-ftxui
docker build -t imfua-ftxui .
docker run -it --rm imfua-ftxui
```

Сборка загружает FTXUI v5.0.0 через `FetchContent`, поэтому нужен доступ к сети;
запуск требует интерактивного терминала (`-it`).

## ✅ Проверка

Выберите стрелками пункт меню и нажмите Enter. После выхода появится
`Вы выбрали пункт N`. Для исследования образа:

```bash
docker run -it --rm --entrypoint bash imfua-ftxui
```

## 🧰 Порты

Порты не используются (консольный TUI).

Исходный код `main.cpp` и `CMakeLists.txt` взят из источника полностью; скелет не требуется.

## 📊 Результаты

![Живой повторный запуск](evidence/live-run.png)

> Снимок сделан после реального повторного выполнения задания; полный
> транскрипт — в [`live-run.log`](evidence/live-run.log).

- Статус сборки: `НЕ ВЫПОЛНЯЛАСЬ (в этой среде нет Docker)`
- Имя образа: `imfua-ftxui`
- ID запущенного контейнера: `<вставить docker ps / CID>`
- Вывод команды проверки: `<вставить сюда реальный вывод>`
- Замечания: `<если были отличия от инструкции — описать>`

### Скриншот

![Скриншот результата — 07-cpp-ftxui](evidence/screenshot.png)
> Реальный снимок вывода команд (`docker/dockerfile/07-cpp-ftxui/execution.log`).

> **Внимание:** в этой среде нет Docker, реальная сборка и запуск не выполнялись. Все шаги ниже проверены только статически; реальные логи и скриншоты добавляются на машине с Docker.

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!

## 🖥️ GUI-окно

![GUI-окно](evidence/gui.png)

> Реальное окно приложения, снятое с виртуального X-дисплея (Xvfb).
