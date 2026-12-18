-- Виконується в окремому підключенні DBeaver від імені 'app_backend'

-- Тест А (ДОЗВОЛЕНО): це має спрацювати, бо ми дали права SELECT
SELECT * FROM Products;

-- Тест Б (ЗАБОРОНЕНО): це має викликати ПОМИЛКУ, бо ми не давали прав DELETE
DELETE FROM Products WHERE id = 1;
