#!/usr/bin/env bash
# 10-redis: команды задания (pull -> run -> проверка -> cleanup).
# Это справочный список команд задания (dry-run): скрипт печатает шаги, не запуская Docker.
# Реальное выполнение с выводом сохранено рядом в execution.log.
set -euo pipefail

step() { printf '\n== %s ==\n' "$1"; }

step "0. Проверка Docker и чистого листа"
cat <<'CMD'
docker version
docker ps -a
CMD

step "1. Загрузка образа"
cat <<'CMD'
docker pull redis:alpine
CMD

step "2. Запуск контейнера"
cat <<'CMD'
docker run -d --name my-redis -p 6379:6379 redis:alpine
docker ps
CMD

step "3. Подключение к Redis CLI"
cat <<'CMD'
docker exec -it my-redis redis-cli
CMD

step "4. Проверка работы"
cat <<'CMD'
PING
SET lesson hello
GET lesson
EXIT
CMD

step "5. Просмотр логов"
cat <<'CMD'
docker logs my-redis
CMD

step "Очистка"
cat <<'CMD'
docker stop my-redis || true
docker rm -f my-redis || true
CMD

printf '\nВсе команды выведены выше; ни одна не была выполнена.\n'
