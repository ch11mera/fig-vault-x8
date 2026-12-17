# Лабораторна робота 5. Управління транзакціями та оптимізація запитів (індекси)

База даних: `collectible_figures_shop` (варіант 8 «Колекційні фігурки та мерч за мотивами фільмів та ігор»), MariaDB 10.4 (XAMPP), DBeaver.

## Базовий рівень

| Файл | Призначення |
|------|-------------|
| `1_transaction_commit.sql` | Транзакція з `COMMIT`: ціна «Плюшевий Pikachu 30 см» 799 → 849, `SELECT` до та після |
| `2_transaction_rollback.sql` | Транзакція з `ROLLBACK`: ціна «Худі Hogwarts» 1499 → 999 всередині транзакції, після відкату знову 1499 |
| `3_create_index.sql` | Індекс `idx_users_name` для колонки `Users.name` |

## Рівень підвищеної складності

| Файл | Призначення |
|------|-------------|
| `lab_5_complex_transaction.sql` | Бізнес-транзакція «оформлення замовлення»: `INSERT` в `Orders`, `INSERT` в `Order_Items` (через `LAST_INSERT_ID()`), `UPDATE` залишку в `Products`, `COMMIT` |
| `lab_5_complex_transaction_check.sql` | Перевірка результатів транзакції в трьох таблицях |
| `lab_5_explain_index.sql` | `EXPLAIN` до індексу, `CREATE INDEX idx_products_price`, `EXPLAIN` після індексу |
| `4_explain_analysis.md` | Текстові результати `EXPLAIN` до та після створення індексу і висновок |
