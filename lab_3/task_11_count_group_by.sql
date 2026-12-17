-- DQL: Агрегація (COUNT + GROUP BY)
-- Кількість товарів у кожній категорії
SELECT
  `category_id`,
  COUNT(*) AS `total_products`
FROM
  `Products`
GROUP BY
  `category_id`;
