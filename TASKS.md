### [Вернуться на Главную](README.md)

## Навигация

- [Базы данных (16)](database/README.md) · [ImageLibrary (23)](docker/image-library/README.md) · [Dockerfile (21)](docker/dockerfile/README.md) · [Docker Compose (9)](docker/compose/README.md) · [CI/CD (19)](ci-cd/README.md)
- [Архитектура](ARCHITECTURE.md) · [Порядок запуска](docs/workflow.md)

# Реестр заданий

> Источник задач: [rurewa/imfua](https://github.com/rurewa/imfua).
> **БД 01–16:** реально выполнены локальным MariaDB 11.4.14; логи и дампы —
> в `database/NN-*/artifacts/`.
> **Docker (ImageLibrary / Dockerfile / Compose):** реально выполнены в Docker Engine 29.1.3;
> фактический вывод — в `docker/<track>/NN-*/execution.log` (один пункт, Ollama,
> ограничен загрузкой образа по сети — честно зафиксировано в логе).
> **CI/CD 19/19:** workflow из `.github/workflows/` успешно запущены в GitHub Actions —
> [сводка с ссылками на run](ci-cd/GITHUB-ACTIONS.md).

## 1. Основы проектирования баз данных (Практика) — `database/`

| № | Каталог | Задание | Источник |
|---|---------|---------|----------|
| 01 | [`01-lesson-1`](database/01-lesson-1/README.md) | SQL-команды для создания и заполнения нормализованных таблиц | [Lesson_1.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Lesson_1.md) |
| 02 | [`02-begin-mysql-1`](database/02-begin-mysql-1/README.md) | Интерактивная работа с MySQL в Docker № 1 | [Begin_MySQL_1.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Begin_MySQL_1.md) |
| 03 | [`03-begin-mysql-2`](database/03-begin-mysql-2/README.md) | Интерактивная работа с MySQL в Docker № 2 | [Begin_MySQL_2.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Begin_MySQL_2.md) |
| 04 | [`04-products`](database/04-products/README.md) | Основные операции: `products 1` и `products 2` | [Products.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Products.md) |
| 05 | [`05-view-mysql`](database/05-view-mysql/README.md) | Руководство по представлениям (VIEW) в MySQL | [VIEW_MySQL.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/VIEW_MySQL.md) |
| 06 | [`06-normalization-1`](database/06-normalization-1/README.md) | Лабораторная № 1 по нормализации (с логом) | [Normalization_1.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Normalization_1.md) |
| 07 | [`07-normalization-2`](database/07-normalization-2/README.md) | Лабораторная № 2 по нормализации (с логом) | [Normalization_2.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Normalization_2.md) |
| 08 | [`08-normalization-3`](database/08-normalization-3/README.md) | Лабораторная № 3 по нормализации (с логом) | [Normalization_3.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Normalization_3.md) |
| 09 | [`09-normalization-4`](database/09-normalization-4/README.md) | Лабораторная № 4 по нормализации (с логом) | [Normalization_4.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Normalization_4.md) |
| 10 | [`10-normalization-5`](database/10-normalization-5/README.md) | Лабораторная № 5 по нормализации (с логом) | [Normalization_5.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Normalization_5.md) |
| 11 | [`11-aliases`](database/11-aliases/README.md) | Лабораторная по алиасам в MySQL | [Aliases.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Aliases.md) |
| 12 | [`12-index`](database/12-index/README.md) | Индексы в MySQL (с логом) | [Index.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Index.md) |
| 13 | [`13-fulltext`](database/13-fulltext/README.md) | FULLTEXT-поиск в MySQL | [FULLTEXT.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/FULLTEXT.md) |
| 14 | [`14-order-by-group-by`](database/14-order-by-group-by/README.md) | Ускорение ORDER BY / GROUP BY | [ORDER_BY_GROUP_BY.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/ORDER_BY_GROUP_BY.md) |
| 15 | [`15-index-join`](database/15-index-join/README.md) | Индексы и JOIN | [Index_JOIN.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Index_JOIN.md) |
| 16 | [`16-normalization-common`](database/16-normalization-common/README.md) | Нормализация: аномалии → 3NF (общая лабораторная) | [Normalization.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Normalization.md) |

## 2. Docker CLI / ImageLibrary — `docker/image-library/`

| № | Каталог | Образ | Источник |
|---|---------|-------|----------|
| 01 | [`01-dockerhub`](docker/image-library/01-dockerhub/README.md) | DockerHub | [DockerHub.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/DockerHub.md) |
| 02 | [`02-nginx`](docker/image-library/02-nginx/README.md) | Nginx | [Nginx.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Nginx.md) |
| 03 | [`03-welcome-to-docker`](docker/image-library/03-welcome-to-docker/README.md) | Welcome to Docker | [WelcomeToDocker.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/WelcomeToDocker.md) |
| 04 | [`04-apache`](docker/image-library/04-apache/README.md) | Apache | [Apache.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Apache.md) |
| 05 | [`05-adminer`](docker/image-library/05-adminer/README.md) | Adminer | [Adminer.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Adminer.md) |
| 06 | [`06-alt-linux`](docker/image-library/06-alt-linux/README.md) | Alt Linux | [AltInDocker.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/AltInDocker.md) |
| 07 | [`07-apache-static-site`](docker/image-library/07-apache-static-site/README.md) | Статический сайт на Apache | [Apache+StaticSite.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Apache+StaticSite.md) |
| 08 | [`08-metasploitable2`](docker/image-library/08-metasploitable2/README.md) | Metasploitable2 | [Metasploitable2.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Metasploitable2.md) |
| 09 | [`09-postgresql`](docker/image-library/09-postgresql/README.md) | PostgreSQL | [PostgreSQL.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/PostgreSQL.md) |
| 10 | [`10-redis`](docker/image-library/10-redis/README.md) | Redis | [Redis.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Redis.md) |
| 11 | [`11-ubuntu`](docker/image-library/11-ubuntu/README.md) | Ubuntu | [Ubuntu.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Ubuntu.md) |
| 12 | [`12-python`](docker/image-library/12-python/README.md) | Python | [Python.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Python.md) |
| 13 | [`13-node-js`](docker/image-library/13-node-js/README.md) | Node.js | [Node.jsForJS.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Node.jsForJS.md) |
| 14 | [`14-mysql`](docker/image-library/14-mysql/README.md) | MySQL | [MySQL.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/MySQL.md) |
| 15 | [`15-mongodb`](docker/image-library/15-mongodb/README.md) | MongoDB | [MongoDB.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/MongoDB.md) |
| 16 | [`16-portainer`](docker/image-library/16-portainer/README.md) | Portainer | [Portainer.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Portainer.md) |
| 17 | [`17-http-file-server`](docker/image-library/17-http-file-server/README.md) | HTTP-сервер раздачи файлов | [HTTPserverFiles.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/HTTPserverFiles.md) |
| 18 | [`18-cadvisor`](docker/image-library/18-cadvisor/README.md) | cAdvisor | [cAdvisor.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/cAdvisor.md) |
| 19 | [`19-speedtest`](docker/image-library/19-speedtest/README.md) | Speedtest | [speedtest.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/speedtest.md) |
| 20 | [`20-file-server`](docker/image-library/20-file-server/README.md) | Файловый обменник | [file-server.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/file-server.md) |
| 21 | [`21-jira`](docker/image-library/21-jira/README.md) | Jira | [Jira.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Jira.md) |
| 22 | [`22-pcb2gcode`](docker/image-library/22-pcb2gcode/README.md) | Pcb2gcode | [Pcb2gcode.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Pcb2gcode.md) |
| 23 | [`23-ollama`](docker/image-library/23-ollama/README.md) | Ollama / Open WebUI | [Ollama.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Ollama.md) |
| 24 | [`24-libredb-studio`](docker/image-library/24-libredb-studio/README.md) | LibreDB Studio | [LibreDB_Studio.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/LibreDB_Studio.md) |
| 25 | [`25-doom-freedoom`](docker/image-library/25-doom-freedoom/README.md) | Doom/Freedoom (п. 23 списка преподавателя) | [Doom.md](https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Doom.md) |

## 3. Dockerfile — `docker/dockerfile/`

| № | Каталог | Задание | Источник |
|---|---------|---------|----------|
| 01 | [`01-hello-world`](docker/dockerfile/01-hello-world/README.md) | Привет, Docker! | [hello-world.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/hello-world.md) |
| 02 | [`02-nginx-static-site`](docker/dockerfile/02-nginx-static-site/README.md) | Статический сайт на Nginx | [my-site.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/my-site.md) |
| 03 | [`03-python`](docker/dockerfile/03-python/README.md) | Простое приложение на Python | [Python.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Python.md) |
| 04 | [`04-flask-python`](docker/dockerfile/04-flask-python/README.md) | Flask + Python (мини-проект) | [Flask+Python_Mini.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Flask+Python_Mini.md) |
| 05 | [`05-dotnet`](docker/dockerfile/05-dotnet/README.md) | C# (.NET) с публикацией | [dotNet.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/dotNet.md) |
| 06 | [`06-cpp`](docker/dockerfile/06-cpp/README.md) | Консольное приложение на C++ | [cpp.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cpp.md) |
| 07 | [`07-cpp-ftxui`](docker/dockerfile/07-cpp-ftxui/README.md) | C++ и FTXUI | [ftxui.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/ftxui.md) |
| 08 | [`08-cpp-ftxui-wow`](docker/dockerfile/08-cpp-ftxui-wow/README.md) | Псевдографическое C++ и FTXUI | [ftxui_wow.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/ftxui_wow.md) |
| 09 | [`09-cpp-fltk`](docker/dockerfile/09-cpp-fltk/README.md) | Оконное приложение C++/FLTK | [cpp_fltk.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cpp_fltk.md) |
| 10 | [`10-rust`](docker/dockerfile/10-rust/README.md) | Приложение на Rust | [Rust.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Rust.md) |
| 11 | [`11-ruby`](docker/dockerfile/11-ruby/README.md) | Приложение на Ruby | [Ruby.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Ruby.md) |
| 12 | [`12-php`](docker/dockerfile/12-php/README.md) | Приложение на PHP | [php.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/php.md) |
| 13 | [`13-node-js`](docker/dockerfile/13-node-js/README.md) | Node.js | [Node_js.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Node_js.md) |
| 14 | [`14-typescript`](docker/dockerfile/14-typescript/README.md) | Приложение на TypeScript | [TypeScript.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/TypeScript.md) |
| 15 | [`15-pascal`](docker/dockerfile/15-pascal/README.md) | Pascal | [Pascal.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Pascal.md) |
| 16 | [`16-java`](docker/dockerfile/16-java/README.md) | Java | [java.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/java.md) |
| 17 | [`17-cpp-qt5`](docker/dockerfile/17-cpp-qt5/README.md) | Qt5 / C++ | [cppQt5.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cppQt5.md) |
| 18 | [`18-cpp-qt6`](docker/dockerfile/18-cpp-qt6/README.md) | Qt6 / C++ | [cppQt6.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cppQt6.md) |
| 19 | [`19-postgres-adminer`](docker/dockerfile/19-postgres-adminer/README.md) | PostgreSQL + Adminer (самостоятельно) | [README.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/README.md) |
| 20 | [`20-postgres-pgadmin`](docker/dockerfile/20-postgres-pgadmin/README.md) | PostgreSQL + pgAdmin (самостоятельно) | [README.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/README.md) |
| 21 | [`21-postgres-cloudbeaver`](docker/dockerfile/21-postgres-cloudbeaver/README.md) | PostgreSQL + CloudBeaver (самостоятельно) | [README.md](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/README.md) |

## 4. Docker Compose — `docker/compose/`

| № | Каталог | Задание | Источник |
|---|---------|---------|----------|
| 01 | [`01-joomla`](docker/compose/01-joomla/README.md) | Joomla | [joomla.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/joomla.md) |
| 02 | [`02-wordpress`](docker/compose/02-wordpress/README.md) | WordPress | [WordPress.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/WordPress.md) |
| 03 | [`03-mysql-phpmyadmin`](docker/compose/03-mysql-phpmyadmin/README.md) | MySQL + phpMyAdmin | [mySQLphpMyAdmin.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/mySQLphpMyAdmin.md) |
| 04 | [`04-postgresql`](docker/compose/04-postgresql/README.md) | PostgreSQL | [PostgresSQL.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgresSQL.md) |
| 05 | [`05-postgres-pgadmin`](docker/compose/05-postgres-pgadmin/README.md) | PostgreSQL + pgAdmin | [PostgreSQL_pgAdmin.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgreSQL_pgAdmin.md) |
| 06 | [`06-drawdb`](docker/compose/06-drawdb/README.md) | drawDB | [drawDB.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/drawDB.md) |
| 07 | [`07-libredb-studio`](docker/compose/07-libredb-studio/README.md) | LibreDB Studio | [LibreDB_Studio.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/LibreDB_Studio.md) |
| 08 | [`08-homehub`](docker/compose/08-homehub/README.md) | Homehub | [Homehub.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/Homehub.md) |
| 09 | [`09-cloudbeaver`](docker/compose/09-cloudbeaver/README.md) | CloudBeaver | [CloudBeaver.md](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/CloudBeaver.md) |

## 5. CI/CD GitHub Actions — `.github/workflows/`

| № | Workflow | Задание | Источник |
|---|----------|---------|----------|
| 01 | [`ci-hello.yml`](.github/workflows/ci-hello.yml) | Первый Pipeline | [hello.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/hello.md) |
| 02 | [`ci-python.yml`](.github/workflows/ci-python.yml) | Пайплайн для Python | [Python.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Python.md) |
| 03 | [`ci-nodejs.yml`](.github/workflows/ci-nodejs.yml) | Node.js / TypeScript REST API | [NodeJS.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/NodeJS.md) |
| 04 | [`ci-go.yml`](.github/workflows/ci-go.yml) | Go | [Go.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go.md) |
| 05 | [`ci-rust-cli.yml`](.github/workflows/ci-rust-cli.yml) | Rust CLI: тесты и линтинг | [Rust_CI_1.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Rust_CI_1.md) |
| 06 | [`ci-php-mysql.yml`](.github/workflows/ci-php-mysql.yml) | PHP + MySQL | [PHP.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/PHP.md) |
| 07 | [`ci-cpp.yml`](.github/workflows/ci-cpp.yml) | C++ | [cpp.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/cpp.md) |
| 08 | [`ci-java.yml`](.github/workflows/ci-java.yml) | Hello Java! | [hello_java.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/hello_java.md) |
| 09 | [`ci-rust-cli-1.yml`](.github/workflows/ci-rust-cli-1.yml) | Pipeline CI на Rust (вариант 1) | [Rust_CI_1.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Rust_CI_1.md) |
| 10 | [`cd-rust-ghcr.yml`](.github/workflows/cd-rust-ghcr.yml) | Rust CLI → GHCR | [CI_CD_Rust.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_Rust.md) |
| 11 | [`cd-go-ghcr.yml`](.github/workflows/cd-go-ghcr.yml) | Go CLI → GHCR | [CI_CD_Go.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_Go.md) |
| 12 | [`cd-go-bin.yml`](.github/workflows/cd-go-bin.yml) | Go CLI → GitHub Releases | [Go_bin.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go_bin.md) |
| 13 | [`cd-python-pyinstaller-bin.yml`](.github/workflows/cd-python-pyinstaller-bin.yml) | Python + PyInstaller → Releases | [Python_PyInstaller_bin.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Python_PyInstaller_bin.md) |
| 14 | [`cd-dotnet-bin.yml`](.github/workflows/cd-dotnet-bin.yml) | C#/.NET CLI → Releases | [Dotnet.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Dotnet.md) |
| 15 | [`cd-go-gui-bin.yml`](.github/workflows/cd-go-gui-bin.yml) | Go GUI → Releases | [CD_Go_GUI.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CD_Go_GUI.md) |
| 16 | [`cd-hexloader-bin.yml`](.github/workflows/cd-hexloader-bin.yml) | Hex Loader → Releases | [HexLoader.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/HexLoader.md) |
| 17 | [`cd-arduino-manager-bin.yml`](.github/workflows/cd-arduino-manager-bin.yml) | Arduino Manager (Fyne) → Releases | [ArduinoManager.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/ArduinoManager.md) |
| 18 | [`cd-static-site-pages.yml`](.github/workflows/cd-static-site-pages.yml) | Статический сайт → GitHub Pages | [CI_CD_static_site_Deploy.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_static_site_Deploy.md) |
| 19 | [`cd-github-pages.yml`](.github/workflows/cd-github-pages.yml) | GitHub Pages (вариант 2) | [CI_Deploy_GitHub_Pages.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_Deploy_GitHub_Pages.md) |

Итого: 16 + 25 (+1 доп. Pcb2gcode) + 21 + 9 + 19 = **90 заданий** (89 по спискам преподавателя + 1 дополнительное).

Каждое задание имеет `execution.log` (Docker) или `artifacts/RESULT.txt` (БД); CI/CD — ссылки на реальные запуски в [ci-cd/README.md](ci-cd/README.md).

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!
