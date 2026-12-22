#!/usr/bin/env bash
# 13-node-js: команды задания (pull -> run -> проверка -> cleanup).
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
docker pull node:alpine
CMD

step "2. Запуск Node.js REPL"
cat <<'CMD'
docker run -it --rm node:alpine node
console.log('Hello from Docker!');
.exit
CMD

step "3. Запуск файла index.js из каталога задания"
cat <<'CMD'
docker run --rm -v "$(pwd)":/app -w /app node:alpine node index.js
CMD

step "4. Однострочный вариант из источника"
cat <<'CMD'
docker run --rm node:alpine node -e "console.log('Hello')"
CMD

step "Очистка"
cat <<'CMD'
docker stop node-js || true
docker rm -f node-js || true
CMD

printf '\nВсе команды выведены выше; ни одна не была выполнена.\n'
