# Лабораторна робота 6. Управління доступом (DCL) та функції SQL/JSON

База даних: `collectible_figures_shop` (варіант 8 «Колекційні фігурки та мерч за мотивами фільмів та ігор»), MariaDB 10.4 (XAMPP), DBeaver.

## Базовий рівень

| Файл | Призначення |
|------|-------------|
| `lab_6_basic_dcl.sql` | `CREATE USER 'web_client'` і `GRANT SELECT ON Products` |
| `lab_6_basic_json.sql` | `JSON_OBJECT()` для одного користувача (id = 1) |

## Рівень підвищеної складності

| Файл | Призначення |
|------|-------------|
| `lab_6_security.sql` | DCL-скрипт політики мінімальних привілеїв: користувач `app_backend` має `SELECT` на `Products`, `Categories`, `Users` та `SELECT, INSERT` на `Orders`, `Order_Items` |
| `lab_6_security_test.sql` | Перевірка в окремому підключенні DBeaver від імені `app_backend`: дозволений `SELECT` і заборонений `DELETE` (помилка `DELETE command denied`) |
| `lab_6_complex_json.sql` | Вкладений JSON: дані клієнта id = 1 і масив усіх його замовлень |

> У MariaDB 10.4 функції `JSON_ARRAYAGG` немає (вона з'явилася в MariaDB 10.5), тому масив замовлень збирається з `JSON_OBJECT()` через `GROUP_CONCAT`, а `JSON_EXTRACT(..., '$')` перетворює зібраний рядок на справжній вкладений JSON-масив.
