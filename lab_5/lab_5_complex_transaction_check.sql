-- Перевірка результатів бізнес-транзакції
-- 1. Нове замовлення в таблиці Orders
SELECT * FROM `Orders` ORDER BY `id` DESC LIMIT 1;

-- 2. Позиція нового замовлення в таблиці Order_Items
SELECT * FROM `Order_Items` WHERE `order_id` = (SELECT MAX(`id`) FROM `Orders`);

-- 3. Залишок товару id=1 у таблиці Products (було 25, має стати 23)
SELECT `id`, `name`, `price`, `stock_quantity` FROM `Products` WHERE `id` = 1;
