# Лабораторна робота 4. Програмування бази даних: представлення, процедури та тригери

База даних: `collectible_figures_shop` (варіант 8 «Колекційні фігурки та мерч за мотивами фільмів та ігор»), MariaDB 10.4 (XAMPP), DBeaver.

## Скрипти створення об'єктів

| Файл | Об'єкт | Призначення |
|------|--------|-------------|
| `lab_4_view.sql` | VIEW `v_Detailed_Orders` | Деталізований звіт про продажі: об'єднує `Orders`, `Users`, `Order_Items`, `Products` |
| `lab_4_procedure.sql` | PROCEDURE `sp_AddNewProduct` | Додає новий товар до каталогу за вхідними параметрами |
| `lab_4_alter_products.sql` | ALTER TABLE `Products` | Додає колонку `updated_at`, яку заповнює тригер |
| `lab_4_trigger.sql` | TRIGGER `trg_Products_BeforeUpdate` | Перед оновленням товару автоматично записує в `updated_at` поточний час |

## Скрипти перевірки роботи

| Файл | Що перевіряє |
|------|--------------|
| `test_view.sql` | `SELECT * FROM v_Detailed_Orders` |
| `test_procedure.sql` | `CALL sp_AddNewProduct(...)` (товар «Funko Pop! Spider-Man») і `SELECT` нового рядка |
| `test_trigger.sql` | Стан товару id = 2 до оновлення, `UPDATE` ціни 6499 → 5999, стан після оновлення (заповнений `updated_at`) |

## Порядок виконання

1. `lab_4_view.sql`, `lab_4_procedure.sql`, `lab_4_alter_products.sql`, `lab_4_trigger.sql` — як SQL-сценарій (Alt+X у DBeaver).
2. `test_view.sql`, `test_procedure.sql`, `test_trigger.sql` — по одному запиту (Ctrl+Enter).
