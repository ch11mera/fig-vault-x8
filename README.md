# База даних інтернет-магазину колекційних фігурок та мерчу

Навчальний проєкт з дисципліни «Організація і збереження баз даних» (ХНЕУ ім. С. Кузнеця), варіант 8:
**колекційні фігурки та мерч за мотивами фільмів та ігор**.

Логічна схема бази даних описана мовою [DBML](https://dbml.dbdiagram.io/docs/) за підходом «Схема як Код».

## Документація

📘 Інтерактивна документація схеми: **https://dbdocs.io/phantasma/collectible-figures-shop**

Документація оновлюється автоматично: після кожного push у гілку `main` зі зміненим `schema.dbml`
GitHub Actions (`.github/workflows/publish-dbdocs.yml`) перевіряє схему і публікує нову версію на dbdocs.io.

## Структура

| Файл | Призначення |
|------|-------------|
| `schema.dbml` | Логічна схема БД (таблиці Users, Categories, Products, Orders, Order_Items) |
| `.github/workflows/publish-dbdocs.yml` | CI/CD: автоматична публікація документації |
| `scripts/1_create_schema.sql` | ЛР2: DDL-скрипт створення таблиць (MySQL) |
| `scripts/2_populate_data.sql` | ЛР2: DML-скрипт наповнення таблиць тестовими даними |
| `lab_3/` | ЛР3: SQL-запити DML та DQL — окремий файл на кожен запит (`task_01`–`task_19`) і збірні файли `lab_3_DML.sql`, `lab_3_DQL.sql`, `lab_3_DQL_extra.sql` |
| `lab_4/` | ЛР4: серверні об'єкти — `lab_4_view.sql` (представлення `v_Detailed_Orders`), `lab_4_procedure.sql` (процедура `sp_AddNewProduct`), `lab_4_alter_products.sql` (колонка `updated_at`), `lab_4_trigger.sql` (тригер `trg_Products_BeforeUpdate`) та скрипти перевірки `test_view.sql`, `test_procedure.sql`, `test_trigger.sql` |
| `lab_5/` | ЛР5: транзакції та індекси — `1_transaction_commit.sql`, `2_transaction_rollback.sql`, `3_create_index.sql`, бізнес-транзакція `lab_5_complex_transaction.sql` (+ перевірка), `lab_5_explain_index.sql` та аналіз планів `4_explain_analysis.md` |
| `lab_6/` | ЛР6: DCL та SQL/JSON — `lab_6_basic_dcl.sql`, `lab_6_basic_json.sql`, політика мінімальних привілеїв `lab_6_security.sql` (+ тест `lab_6_security_test.sql`), вкладений JSON `lab_6_complex_json.sql` |

## Схема

- **Users** — клієнти магазину (унікальний email, хеш пароля, дата реєстрації)
- **Categories** — категорії товарів
- **Products** — товари (ціна, кількість на складі, категорія)
- **Orders** — замовлення клієнтів (статус, дата створення)
- **Order_Items** — асоціативна таблиця «замовлення ↔ товар» (кількість, ціна на момент покупки)
