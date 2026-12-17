-- DML: Додавання нового користувача (Create)
INSERT INTO `Users` (`name`, `email`, `password_hash`) VALUES
('Олег Ткачук', 'oleh.tkachuk@gmail.com', 'hash_fig_11');

-- DML: Додавання нового товару (Create)
INSERT INTO `Products` (`name`, `description`, `price`, `stock_quantity`, `category_id`) VALUES
('Funko Pop! Geralt of Rivia', 'The Witcher. Вінілова фігурка, висота 9,5 см.', 949.00, 20, 1);

-- DML: Оновлення ціни товару (Update) - знижка на Funko Pop! Darth Vader
UPDATE `Products`
SET `price` = 799.00
WHERE `name` = 'Funko Pop! Darth Vader';

-- DML: Видалення позиції з замовлення (Delete) - Медальйон Відьмака із замовлення №1
DELETE FROM `Order_Items`
WHERE `order_id` = 1 AND `product_id` = 9;
