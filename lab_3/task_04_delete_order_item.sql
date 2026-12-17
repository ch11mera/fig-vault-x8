-- DML: Видалення позиції з замовлення (Delete) - Медальйон Відьмака із замовлення №1
DELETE FROM `Order_Items`
WHERE `order_id` = 1 AND `product_id` = 9;
