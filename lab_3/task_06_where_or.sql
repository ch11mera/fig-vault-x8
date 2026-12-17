-- DQL: Фільтрація (WHERE + OR)
-- Колекційні статуетки (category_id = 2) або товари дешевші за 400 грн
SELECT *
FROM `Products`
WHERE `category_id` = 2 OR `price` < 400;
