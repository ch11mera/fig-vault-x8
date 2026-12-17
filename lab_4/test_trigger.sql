-- 1. Стан товару "Iron Studios Batman 1/10" ДО оновлення (updated_at = NULL)
SELECT * FROM Products WHERE id = 2;

-- 2. Оновлюємо ціну товару - це "розбудить" тригер
UPDATE Products
SET price = 5999.00
WHERE id = 2;

-- 3. Стан товару ПІСЛЯ оновлення: нова ціна та заповнена колонка updated_at
SELECT * FROM Products WHERE id = 2;
