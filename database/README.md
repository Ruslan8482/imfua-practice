### [Вернуться на Главную](../README.md)

## Навигация

- [Быстрая навигация](../README.md#быстрая-навигация-1-клик-до-решения)
- [Реестр заданий](../TASKS.md)
- [Архитектура](../ARCHITECTURE.md)

# Лабораторные по основам проектирования баз данных

16 лабораторных из [курса](https://github.com/rurewa/imfua/tree/main/content/Courses/Basics_database_design)
**в порядке преподавателя**. Первый столбец ведёт **сразу в отчёт/решение** (1 клик).

| № | Решение (1 клик) | Что делаем | Итог / лог |
|---:|---|---|---|
| 01 | [01-lesson-1](01-lesson-1/README.md) | 4 нормализованные таблицы: customers, products, reports, report_items | [RESULT.txt](01-lesson-1/artifacts/RESULT.txt) |
| 02 | [02-begin-mysql-1](02-begin-mysql-1/README.md) | первый запуск MySQL в Docker, создание БД/таблиц, лог | [RESULT.txt](02-begin-mysql-1/artifacts/RESULT.txt) |
| 03 | [03-begin-mysql-2](03-begin-mysql-2/README.md) | SELECT/IN/агрегаты/JOIN/подзапросы/UPDATE/DELETE/ALTER, дамп и восстановление | [RESULT.txt](03-begin-mysql-2/artifacts/RESULT.txt) |
| 04 | [04-products](04-products/README.md) | операции над products 1 / products 2 (EXCEPT, INTERSECT) | [RESULT.txt](04-products/artifacts/RESULT.txt) |
| 05 | [05-view-mysql](05-view-mysql/README.md) | представления, фильтрация лога через VIEW | [RESULT.txt](05-view-mysql/artifacts/RESULT.txt) |
| 06 | [06-normalization-1](06-normalization-1/README.md) | нормализация sales_unnormalized_2 → 3NF | [RESULT.txt](06-normalization-1/artifacts/RESULT.txt) |
| 07 | [07-normalization-2](07-normalization-2/README.md) | нормализация sales_unnormalized → 3NF | [RESULT.txt](07-normalization-2/artifacts/RESULT.txt) |
| 08 | [08-normalization-3](08-normalization-3/README.md) | лабораторная № 3 по нормализации | [RESULT.txt](08-normalization-3/artifacts/RESULT.txt) |
| 09 | [09-normalization-4](09-normalization-4/README.md) | лабораторная № 4 по нормализации | [RESULT.txt](09-normalization-4/artifacts/RESULT.txt) |
| 10 | [10-normalization-5](10-normalization-5/README.md) | лабораторная № 5 по нормализации | [RESULT.txt](10-normalization-5/artifacts/RESULT.txt) |
| 11 | [11-aliases](11-aliases/README.md) | алиасы в SELECT/FROM/JOIN/подзапросах | [RESULT.txt](11-aliases/artifacts/RESULT.txt) |
| 12 | [12-index](12-index/README.md) | EXPLAIN до/после индекса, составные и покрывающие индексы | [RESULT.txt](12-index/artifacts/RESULT.txt) |
| 13 | [13-fulltext](13-fulltext/README.md) | FULLTEXT: natural language, boolean, query expansion | [RESULT.txt](13-fulltext/artifacts/RESULT.txt) |
| 14 | [14-order-by-group-by](14-order-by-group-by/README.md) | устранение Using filesort / Using temporary | [RESULT.txt](14-order-by-group-by/artifacts/RESULT.txt) |
| 15 | [15-index-join](15-index-join/README.md) | индексы для JOIN, порядок соединения | [RESULT.txt](15-index-join/artifacts/RESULT.txt) |
| 16 | [16-normalization-common](16-normalization-common/README.md) | аномалии → 3NF, проверка переноса данных | [RESULT.txt](16-normalization-common/artifacts/RESULT.txt) |

## ✅ Статус

Все 16 лабораторных **реально выполнены** локальным MariaDB 11.4.14.
В каждом `NN-*/artifacts/` — настоящие `general.log`, `my_actions.log`,
`execution-output.txt`, `RESULT.txt` и дампы; отчёты заполнены фактическими результатами.

## 🧰 Запуск

Вариант без Docker (тот, что использовался здесь):

```bash
bash scripts/start-local-mariadb.sh
bash scripts/collect-evidence.sh
```

Вариант с Docker (по оригинальной инструкции):

```bash
make run-lab LAB=01-lesson-1
docker exec -it imfua-01-lesson-1 mysql -uroot -proot
# выполняем 01_schema.sql, 02_seed.sql, 03_queries.sql
bash scripts/export-log.sh 01-lesson-1
bash scripts/dump-db.sh 01-lesson-1 <имя_базы>
```

Общий конфиг `database/_shared/my.cnf` обеспечивает UTF-8 и `general_log`.
Подробнее — [docs/workflow.md](../docs/workflow.md) и [docs/my-cnf.md](../docs/my-cnf.md).

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!

## 📸 Скриншоты (Базы данных)

- [01-lesson-1 (терминал)](01-lesson-1/evidence/screenshot.png)
- [02-begin-mysql-1 (терминал)](02-begin-mysql-1/evidence/screenshot.png)
- [03-begin-mysql-2 (терминал)](03-begin-mysql-2/evidence/screenshot.png)
- [04-products (терминал)](04-products/evidence/screenshot.png)
- [05-view-mysql (терминал)](05-view-mysql/evidence/screenshot.png)
- [06-normalization-1 (терминал)](06-normalization-1/evidence/screenshot.png)
- [07-normalization-2 (терминал)](07-normalization-2/evidence/screenshot.png)
- [08-normalization-3 (терминал)](08-normalization-3/evidence/screenshot.png)
- [09-normalization-4 (терминал)](09-normalization-4/evidence/screenshot.png)
- [10-normalization-5 (терминал)](10-normalization-5/evidence/screenshot.png)
- [11-aliases (терминал)](11-aliases/evidence/screenshot.png)
- [12-index (терминал)](12-index/evidence/screenshot.png)
- [13-fulltext (терминал)](13-fulltext/evidence/screenshot.png)
- [14-order-by-group-by (терминал)](14-order-by-group-by/evidence/screenshot.png)
- [15-index-join (терминал)](15-index-join/evidence/screenshot.png)
- [16-normalization-common (терминал)](16-normalization-common/evidence/screenshot.png)
