#!/usr/bin/env bash
# 06-alt-linux: команды задания (pull -> run -> проверка -> cleanup).
# Это справочный список команд задания (dry-run): скрипт печатает шаги, не запуская Docker.
# Реальное выполнение с выводом сохранено рядом в execution.log.
set -euo pipefail

step() { printf '\n== %s ==\n' "$1"; }

step "0. Проверка Docker и чистого листа"
cat <<'CMD'
docker version
docker ps -a
CMD

step "1. Загрузка готового образа"
cat <<'CMD'
docker pull alt:sisyphus
CMD

step "2. Запуск и вход в контейнер (--rm — автоудаление после выхода)"
cat <<'CMD'
docker run -ti --rm --name alt alt:sisyphus /bin/bash
CMD

step "3. Установка и запуск Fastfetch"
cat <<'CMD'
apt-get update && apt-get install fastfetch
fastfetch
CMD

step "4. Выход из контейнера"
cat <<'CMD'
exit
CMD

step "5. Проверка результата"
cat <<'CMD'
docker images alt
docker ps -a
CMD

step "Очистка"
cat <<'CMD'
docker stop alt || true
docker rm -f alt || true
CMD

printf '\nВсе команды выведены выше; ни одна не была выполнена.\n'
