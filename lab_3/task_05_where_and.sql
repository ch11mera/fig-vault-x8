-- DQL: Фільтрація (WHERE + AND)
-- Фігурки Funko Pop (category_id = 1) дешевші за 900 грн
SELECT *
FROM `Products`
WHERE `category_id` = 1 AND `price` < 900;
