-- DQL: INNER JOIN (4 таблиці)
-- Звіт про продажі: клієнт, товар, кількість, статус (лише завершені замовлення)
SELECT
  u.name AS customer_name,
  p.name AS product_name,
  oi.quantity,
  o.status
FROM
  Users AS u
INNER JOIN
  Orders AS o ON u.id = o.user_id
INNER JOIN
  Order_Items AS oi ON o.id = oi.order_id
INNER JOIN
  Products AS p ON oi.product_id = p.id
WHERE
  o.status = 'completed'
ORDER BY
  u.name;
