-- DQL: Фільтрація (WHERE + AND)
-- Фігурки Funko Pop (category_id = 1) дешевші за 900 грн
SELECT *
FROM `Products`
WHERE `category_id` = 1 AND `price` < 900;

-- DQL: Фільтрація (WHERE + OR)
-- Колекційні статуетки (category_id = 2) або товари дешевші за 400 грн
SELECT *
FROM `Products`
WHERE `category_id` = 2 OR `price` < 400;

-- DQL: Фільтрація (WHERE + IN)
-- Замовлення зі статусом shipped або completed
SELECT *
FROM `Orders`
WHERE `status` IN ('shipped', 'completed');

-- DQL: Фільтрація (WHERE + LIKE)
-- Користувачі з поштою на gmail.com
SELECT *
FROM `Users`
WHERE `email` LIKE '%@gmail.com';

-- DQL: Сортування за однією колонкою (ORDER BY ... DESC)
-- Усі товари від найдорожчого до найдешевшого
SELECT *
FROM `Products`
ORDER BY `price` DESC;

-- DQL: Сортування за кількома колонками (ORDER BY ... ASC, ... DESC)
-- Товари за категорією (за зростанням), а в межах категорії - за ціною (за спаданням)
SELECT *
FROM `Products`
ORDER BY `category_id` ASC, `price` DESC;
