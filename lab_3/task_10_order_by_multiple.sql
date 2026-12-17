-- DQL: Сортування за кількома колонками (ORDER BY ... ASC, ... DESC)
-- Товари за категорією (за зростанням), а в межах категорії - за ціною (за спаданням)
SELECT *
FROM `Products`
ORDER BY `category_id` ASC, `price` DESC;
