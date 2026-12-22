### [Вернуться на Главную](../../README.md)

## Навигация

- [Реестр заданий](../../TASKS.md)
- [Архитектура](../../ARCHITECTURE.md)
- [Источник](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Normalization_5.md)

# Лабораторная № 5 по нормализации: заказы, клиенты и классификация товаров → 3NF

- **Оригинал:** [Normalization_5.md](https://github.com/rurewa/imfua/blob/main/content/Courses/Basics_database_design/content/bd/Normalization_5.md)
- **Каталог:** `database/10-normalization-5`
- **Контейнер:** `imfua-10-normalization-5`
- **База данных:** `orders_class_norm`
- **Порядок файлов:** `01_schema.sql` → `02_seed.sql` → `03_queries.sql`; запуск — `commands.sh`

> ✅ **Статус отчёта: выполнено.** Лабораторная реально выполнена локально на MariaDB 11.4.14
> (совместимый с MySQL 8.0 дистрибутив), а не в Docker: Docker в этой среде недоступен.
> Доказательства: [general.log](artifacts/general.log), [my_actions.log](artifacts/my_actions.log),
> [execution-output.txt](artifacts/execution-output.txt), [RESULT.txt](artifacts/RESULT.txt)
> и дампы в `artifacts/`. Скриншоты в `evidence/` не создавались (нет GUI).

## 🎯 1. Цель

Нормализовать до 3NF таблицу с заголовками
«Код заказа | Дата | Код клиента | Имя клиента | Код товара | Название товара | Цена | Код товарной классификации | Имя товарной классификации | Количество».
Клиента ведём по коду заказа, товары классифицируем по коду товарной классификации.

## ⚠️ 2. Допущение по данным

**В исходном задании приведена только структура таблицы, строки не заданы; ниже использован демонстрационный набор данных, схема и правила 3NF соответствуют условию.**

Набор строк составлен в том же стиле, что и данные лабораторных № 1/№ 2: коды заказов
7001–7004, клиенты 801–803, товары 401–405, классы 1 («Электроника») и 2 («Мебель»),
даты 2026 года. Один товар обязательно принадлежит одному классу.

### Исходная «плохая» таблица `orders_class_unnormalized`

| order_id | order_date | client_id | client_name | product_id | product_name | price | class_id | class_name | quantity |
|----------|------------|-----------|-------------|------------|--------------|-------|----------|------------|----------|
| 7001 | 2026-12-01 | 801 | ООО «Ромашка» | 401 | Монитор | 15000.00 | 1 | Электроника | 2 |
| 7001 | 2026-12-01 | 801 | ООО «Ромашка» | 402 | Мышь | 1000.00 | 1 | Электроника | 3 |
| 7002 | 2026-12-02 | 802 | ООО «Василёк» | 403 | Стул | 4500.00 | 2 | Мебель | 4 |
| 7003 | 2026-12-03 | 801 | ООО «Ромашка» | 404 | Клавиатура | 2000.00 | 1 | Электроника | 1 |
| 7003 | 2026-12-03 | 801 | ООО «Ромашка» | 405 | Стол | 12000.00 | 2 | Мебель | 1 |
| 7004 | 2026-12-04 | 803 | ИП Петров | 402 | Мышь | 1000.00 | 1 | Электроника | 5 |

### Нарушения

1. **Повторяющиеся группы.** Дата и клиент повторяются в каждой позиции заказа; название и цена товара, а также класс повторяются в каждом заказе с этим товаром.
2. **2NF.** Ключ — `(order_id, product_id)`; `order_date`, `client_id`, `client_name` зависят только от `order_id`, а `product_name`, `price`, `class_id`, `class_name` — только от `product_id`.
3. **3NF.** Транзитивные зависимости: `client_id → client_name`, `product_id → product_name, price, class_id`, `class_id → class_name`.
4. **Аномалии:**

| Аномалия | Что происходит в «плохой» таблице | Как исправляется в 3NF |
|----------|-----------------------------------|------------------------|
| Обновления | Переименование класса 1 в одной строке даёт товару 401 два разных названия класса | Название хранится один раз в `classifications`, достаточно одного `UPDATE` |
| Удаления | Удаление заказов 7001 и 7003 стирает клиента 801 | Клиент остаётся в `customers`; классы и товары тоже остаются |
| Вставки | Нельзя добавить класс без товара или клиента без заказа без строк с `NULL` | `INSERT INTO classifications/customers` работает отдельно |

## 3. Целевая схема (3NF)

| Таблица | Назначение | Ключ |
|---------|-----------|------|
| `customers` | клиенты (`client_id`, `client_name`) | PK `client_id` |
| `classifications` | товарные классы (`class_id`, `class_name`) | PK `class_id` |
| `products` | товары (`product_id`, `product_name`, `price`, `class_id`) | PK `product_id`, FK → `classifications` |
| `orders` | шапки заказов (`order_id`, `order_date`, `client_id`) | PK `order_id`, FK → `customers` |
| `order_items` | позиции (`order_id`, `product_id`, `quantity`) | PK `(order_id, product_id)`, FK → `orders`, `products` |

Пять таблиц вместо четырёх: справочник `classifications` убирает транзитивную зависимость
`product_id → class_id → class_name`, а `class_id` хранится один раз в `products`.

## 📋 4. Шаги выполнения

1. `bash commands.sh` поднимает контейнер, очищает лог, выполняет скрипты и выгружает артефакты.
2. `01_schema.sql` создаёт БД `orders_class_norm`, исходную и пять пустых таблиц 3NF.
3. `02_seed.sql` загружает 6 демонстрационных строк в `orders_class_unnormalized`.
4. `03_queries.sql`: перенос через `INSERT ... SELECT`, проверки, демонстрация аномалий
   в транзакции с `ROLLBACK`, удаление старой таблицы в конце.
5. Заполнить разделы 5 и 6 реальными результатами и скриншотами.

Ручной ввод SQL:

```bash
docker exec -it imfua-10-normalization-5 mysql --default-character-set=utf8mb4 -uroot -proot
```

## 📊 5. Результаты проверок (реальный запуск)

| Проверка | Ожидаемое значение | Фактический результат |
|----------|--------------------|------------------------|
| `SUM(price * quantity)` до нормализации | 70 000.00 | `total_old = 70000.00` |
| `SUM(p.price * oi.quantity)` после нормализации | 70 000.00 | `total_new = 70000.00` |
| Заказов: `DISTINCT order_id` / `COUNT(*) FROM orders` | 4 / 4 | `old_orders = 4`, `new_orders = 4` |
| Клиентов: `DISTINCT client_id` / `COUNT(*) FROM customers` | 3 / 3 | `old_customers = 3`, `new_customers = 3` |
| Товаров: `DISTINCT product_id` / `COUNT(*) FROM products` | 5 / 5 | `old_products = 5`, `new_products = 5` |
| Классов: `DISTINCT class_id` / `COUNT(*) FROM classifications` | 2 / 2 | `old_classes = 2`, `new_classes = 2` |
| Позиций: исходных / `COUNT(*) FROM order_items` | 6 / 6 | `old_items = 6`, `new_items = 6` |
| «Сколько потратил клиент 801?» | 47 000.00 | `801	ООО «Ромашка»	47000.00` |
| Сумма по классу «Электроника» | 40 000.00 | `1	Электроника	40000.00`; также `2	Мебель	30000.00` |
| Аномалии после 3NF | класс переименовывается в одной строке; клиент и класс без заказов возможны | В «плохой» таблице класс 1 даёт `Бытовая техника` и `Электроника`; в `classifications` после `UPDATE` одна строка `1	Бытовая техника`; после удаления заказов 7001/7003 клиент `801	ООО «Ромашка»` остаётся, товары `401`, `402`, `404` остаются в классе 1; `3	Одежда` добавлен без заказов |

## 📎 Доказательства выполнения

- [artifacts/general.log](artifacts/general.log) — полный general-лог MariaDB 11.4.14 (7829 байт).
- [artifacts/my_actions.log](artifacts/my_actions.log) — отфильтрованный лог выполненных SQL-команд (156 строк).
- [artifacts/execution-output.txt](artifacts/execution-output.txt) — реальный вывод `01_schema.sql`, `02_seed.sql`, `03_queries.sql`.
- [artifacts/RESULT.txt](artifacts/RESULT.txt) — коды возврата `0, 0, 0`, ошибок 0.
- [artifacts/orders_class_norm-dump.sql](artifacts/orders_class_norm-dump.sql) — дамп базы `orders_class_norm` (5585 байт).

Скриншоты в `evidence/` не создавались (нет GUI); их роль выполняют логи и вывод запросов.

## 📸 6. Места под скриншоты (`evidence/`)

| № | Что снимаем | Файл | Статус |
|---|-------------|------|--------|
| 1 | Исходная таблица `SELECT * FROM orders_class_unnormalized` | `evidence/01-source-table.png` | `не создавался (нет GUI)` |
| 2 | Пять созданных таблиц (`SHOW TABLES`, `DESCRIBE`) | `evidence/02-schema.png` | `не создавался (нет GUI)` |
| 3 | Результат `INSERT ... SELECT` и данные справочников | `evidence/03-migration.png` | `не создавался (нет GUI)` |
| 4 | Сравнение сумм, количеств и суммы по классу | `evidence/04-checks.png` | `не создавался (нет GUI)` |
| 5 | Демонстрация аномалий и их исчезновения | `evidence/05-anomalies.png` | `не создавался (нет GUI)` |
| 6 | Лог действий без служебных записей | `evidence/06-log.png` | `не создавался (нет GUI)` |

## 📎 7. Артефакты

| Путь | Содержимое |
|------|------------|
| `artifacts/general.log` | сырой general-лог локального MariaDB 11.4.14 |
| `artifacts/my_actions.log` | отфильтрованный лог только действий пользователя |
| `artifacts/execution-output.txt` | реальный вывод всех трёх SQL-скриптов |
| `artifacts/RESULT.txt` | сводка: коды возврата `0, 0, 0`, ошибок 0 |
| `artifacts/orders_class_norm-dump.sql` | дамп нормализованной базы после проверок |

Перечисленные файлы реально находятся в `artifacts/`; дампа «до переноса» нет, каталог `evidence/` пуст (скриншоты не создавались, нет GUI).

## ✅ 8. Чек-лист сдачи

- [x] В отчёте указано допущение об отсутствии строк в исходном задании.
- [x] `my.cnf` совпадает с `database/_shared/my.cnf`, UTF-8 без BOM, LF.
- [x] Скрипты выполнены по порядку: `01_schema.sql`, `02_seed.sql`, `03_queries.sql`.
- [x] Суммы и количества до/после переноса совпадают.
- [x] Классификация товаров хранится один раз на товар.
- [x] Показаны все три аномалии и их исчезновение в 3NF.
- [x] Старая таблица `orders_class_unnormalized` удалена в конце.
- [x] `artifacts/my_actions.log` содержит только осмысленные SQL-команды.
- [x] Дамп базы находится в `artifacts/`.
- [x] В раздел 5 вставлены реальные результаты; скриншоты не создавались (нет GUI).

> Если вы обнаружили ошибку в этом тексте - сообщите пожалуйста автору!

## 📸 Скриншот результата

![Живой повторный запуск](evidence/live-run.png)

> Снимок сделан после реального повторного выполнения задания; полный
> транскрипт — в [`live-run.log`](evidence/live-run.log).

![Скриншот результата — 10-normalization-5](evidence/screenshot.png)
> Реальный снимок вывода команд (`database/10-normalization-5/artifacts/RESULT.txt`).
