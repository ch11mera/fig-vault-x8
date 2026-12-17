-- DQL: Фільтрація (WHERE + LIKE)
-- Користувачі з поштою на gmail.com
SELECT *
FROM `Users`
WHERE `email` LIKE '%@gmail.com';
