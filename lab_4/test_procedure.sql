-- 1. Викликаємо процедуру, щоб додати новий товар
CALL sp_AddNewProduct(
    'Funko Pop! Spider-Man',
    'Marvel. Вінілова фігурка, висота 9,5 см.',
    899.00,
    15,
    1 -- ID категорії "Фігурки Funko Pop"
);

-- 2. Перевіряємо, чи з'явився товар у таблиці
SELECT * FROM `Products` WHERE `name` = 'Funko Pop! Spider-Man';
