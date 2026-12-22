### [Вернуться на Главную](../../../README.md)

## Навигация

- [Реестр заданий](../../../TASKS.md)
- [Архитектура](../../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go.md)

# Go CI (`ci-go.yml`)

Источник: [Go.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go.md)

## 🎯 Что делает пайплайн

1. Проверяет форматирование `gofmt -l`.
2. Запускает `go vet ./...`.
3. Запускает `go test -v -coverprofile=coverage.out ./...` и загружает отчёт в артефакты.
4. При `push` собирает multi-stage Docker-образ и делает smoke-тест.

## 📋 Локальный запуск

```bash
go fmt ./...
go vet ./...
go test -v ./...
```

## 📸 Скриншот

> 📄 Реальный вывод выполнения — в [запусках GitHub Actions](../../GITHUB-ACTIONS.md) (скриншоты GUI в headless-среде не создавались).

> Placeholder: положите реальный скриншот вкладки **Actions** в `evidence/workflow.png`.

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
