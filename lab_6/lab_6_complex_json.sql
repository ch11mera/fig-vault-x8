-- Клієнт №1 та список усіх його замовлень одним JSON-документом.
-- У MariaDB 10.4 (XAMPP) функції JSON_ARRAYAGG немає (вона з'явилася у MariaDB 10.5),
-- тому масив збирається з об'єктів JSON_OBJECT через GROUP_CONCAT,
-- а JSON_EXTRACT(..., '$') перетворює зібраний рядок на справжній вкладений JSON-масив.
SELECT
    JSON_OBJECT(
        'client_name', u.name,
        'client_email', u.email,
        'orders_history', JSON_EXTRACT(
            CONCAT('[',
                GROUP_CONCAT(
                    JSON_OBJECT(
                        'order_id', o.id,
                        'status', o.status,
                        'date', o.created_at
                    )
                ),
            ']'),
        '$')
    ) AS client_full_data
FROM
    Users AS u
JOIN
    Orders AS o ON u.id = o.user_id
WHERE
    u.id = 1
GROUP BY
    u.id;
