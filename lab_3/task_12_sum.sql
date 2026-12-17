-- DQL: Агрегація (SUM)
-- Загальна вартість усіх товарів на складі
SELECT
  SUM(`price` * `stock_quantity`) AS `total_stock_value`
FROM
  `Products`;
