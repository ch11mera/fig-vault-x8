-- 1. Дивимося на ціну "ДО"
SELECT * FROM `Products` WHERE `id` = 5;

-- 2. Починаємо транзакцію
START TRANSACTION;

-- 3. Виконуємо нашу DML-операцію
UPDATE `Products`
SET `price` = 849.00 -- Нова ціна "Плюшевий Pikachu 30 см"
WHERE `id` = 5;

-- 4. Завершуємо транзакцію ТА ЗБЕРІГАЄМО ЗМІНИ
COMMIT;

-- 5. Дивимося на ціну "ПІСЛЯ"
SELECT * FROM `Products` WHERE `id` = 5;
