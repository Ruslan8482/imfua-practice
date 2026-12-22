### [Вернуться на Главную](../README.md)

## Навигация

- [Быстрая навигация](../README.md#быстрая-навигация-1-клик-до-решения)
- [Реестр заданий](../TASKS.md)
- [Архитектура](../ARCHITECTURE.md)

# Docker

Три трека из репозитория `rurewa/imfua` — **каждый список в порядке преподавателя, 1 клик до решения**:

| Трек | Список решений (1 клик) | Заданий | Доказательства |
|------|-------------------------|---------|----------------|
| Docker CLI / ImageLibrary | [Открыть ImageLibrary](image-library/README.md) | 23 (+2 доп.) | `execution.log` в каждом задании |
| Dockerfile | [Открыть Dockerfile](dockerfile/README.md) | 21 | `execution.log` в каждом задании |
| Docker Compose | [Открыть Docker Compose](compose/README.md) | 9 | `execution.log` в каждом задании |

## 🧰 Запуск

```bash
cd docker/image-library/02-nginx && bash commands.sh
cd docker/dockerfile/03-python && docker build -t imfua-python . && docker run --rm imfua-python
cd docker/compose/03-mysql-phpmyadmin && docker compose up -d
```

Справочные `commands.sh` показывают шаги задания; фактический вывод сохранён в
`execution.log` рядом с каждым `README.md`.

## ⚠️ Важно

Опасные задания (Metasploitable2, Jira, Ollama и тяжёлые образы) запускайте только
по инструкции источника и только в изолированном окружении. Секреты хранятся в
`.env.example` — перед запуском скопируйте его в `.env` и замените пароли.

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
