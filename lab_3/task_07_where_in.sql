-- DQL: Фільтрація (WHERE + IN)
-- Замовлення зі статусом shipped або completed
SELECT *
FROM `Orders`
WHERE `status` IN ('shipped', 'completed');
