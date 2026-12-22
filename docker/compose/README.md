### [Вернуться на Главную](../../README.md)

## Навигация

- [Быстрая навигация](../../README.md#быстрая-навигация-1-клик-до-решения)
- [Реестр заданий](../../TASKS.md)
- [ImageLibrary](../image-library/README.md) · [Dockerfile](../dockerfile/README.md)

# Docker Compose — решения

Проекты расположены **в порядке преподавателя**:
[content/Docker/DockerCompose/README.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/README.md).
Первый столбец ведёт **сразу в решение**, рядом — условие, лог и команды.

| № | Решение (1 клик) | Условие | Лог выполнения | Команды |
|---:|---|---|---|---|
| 1 | [Joomla](01-joomla/README.md) | [joomla.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/joomla.md) | [execution.log](01-joomla/execution.log) | [commands.sh](01-joomla/commands.sh) |
| 2 | [WordPress](02-wordpress/README.md) | [WordPress.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/WordPress.md) | [execution.log](02-wordpress/execution.log) | [commands.sh](02-wordpress/commands.sh) |
| 3 | [MySQL + phpMyAdmin](03-mysql-phpmyadmin/README.md) | [mySQLphpMyAdmin.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/mySQLphpMyAdmin.md) | [execution.log](03-mysql-phpmyadmin/execution.log) | [commands.sh](03-mysql-phpmyadmin/commands.sh) |
| 4 | [PostgreSQL](04-postgresql/README.md) | [PostgresSQL.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgresSQL.md) | [execution.log](04-postgresql/execution.log) | [commands.sh](04-postgresql/commands.sh) |
| 5 | [PostgreSQL + pgAdmin](05-postgres-pgadmin/README.md) | [PostgreSQL_pgAdmin.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgreSQL_pgAdmin.md) | [execution.log](05-postgres-pgadmin/execution.log) | [commands.sh](05-postgres-pgadmin/commands.sh) |
| 6 | [drawDB](06-drawdb/README.md) | [drawDB.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/drawDB.md) | [execution.log](06-drawdb/execution.log) | [commands.sh](06-drawdb/commands.sh) |
| 7 | [LibreDB Studio](07-libredb-studio/README.md) | [LibreDB_Studio.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/LibreDB_Studio.md) | [execution.log](07-libredb-studio/execution.log) | [commands.sh](07-libredb-studio/commands.sh) |
| 8 | [Homehub](08-homehub/README.md) | [Homehub.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/Homehub.md) | [execution.log](08-homehub/execution.log) | [commands.sh](08-homehub/commands.sh) |
| 9 | [CloudBeaver](09-cloudbeaver/README.md) | [CloudBeaver.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/CloudBeaver.md) | [execution.log](09-cloudbeaver/execution.log) | [commands.sh](09-cloudbeaver/commands.sh) |

Проверка в headless-среде: `docker compose up -d`, `docker compose ps`, `curl`,
`docker compose logs`, затем `docker compose down -v`.

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!

## 📸 Скриншоты (Docker Compose)

- [01-joomla (терминал)](01-joomla/evidence/screenshot.png)
- [02-wordpress (терминал)](02-wordpress/evidence/screenshot.png)
- [03-mysql-phpmyadmin (браузер)](03-mysql-phpmyadmin/evidence/screenshot.png)
- [04-postgresql (терминал)](04-postgresql/evidence/screenshot.png)
- [05-postgres-pgadmin (браузер)](05-postgres-pgadmin/evidence/screenshot.png)
- [06-drawdb (терминал)](06-drawdb/evidence/screenshot.png)
- [07-libredb-studio (терминал)](07-libredb-studio/evidence/screenshot.png)
- [08-homehub (браузер)](08-homehub/evidence/screenshot.png)
- [09-cloudbeaver (браузер)](09-cloudbeaver/evidence/screenshot.png)
