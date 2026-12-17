-- Наповнення бази даних "Колекційні фігурки та мерч за мотивами фільмів та ігор"

-- Таблиця Users
INSERT INTO `Users` (`name`, `email`, `password_hash`) VALUES
('Дмитро Савченко', 'd.savchenko@gmail.com', 'hash_fig_01'),
('Анна Литвиненко', 'anna.lytvynenko@ukr.net', 'hash_fig_02'),
('Максим Гончаренко', 'max.honcharenko@gmail.com', 'hash_fig_03'),
('Ірина Захарченко', 'iryna.z@meta.ua', 'hash_fig_04'),
('Богдан Руденко', 'bohdan.rudenko@gmail.com', 'hash_fig_05'),
('Катерина Олійник', 'kate.oliinyk@gmail.com', 'hash_fig_06'),
('Артем Кузьменко', 'artem.kuzmenko@ukr.net', 'hash_fig_07'),
('Софія Павленко', 'sofia.pavlenko@gmail.com', 'hash_fig_08'),
('Владислав Мороз', 'vlad.moroz@bigmir.net', 'hash_fig_09'),
('Дарина Яковенко', 'daryna.yakovenko@gmail.com', 'hash_fig_10');

-- Таблиця Categories
INSERT INTO `Categories` (`name`, `description`) VALUES
('Фігурки Funko Pop', 'Вінілові фігурки Funko Pop за мотивами фільмів, серіалів та ігор'),
('Колекційні статуетки', 'Преміальні статуетки з полістоуну та смоли у масштабі'),
('Екшн-фігурки', 'Рухомі фігурки з аксесуарами та змінними деталями'),
('Аніме-фігурки', 'Фігурки Nendoroid, figma та PVC за аніме та відеоіграми'),
('М''які іграшки', 'Плюшеві іграшки з персонажами фільмів та ігор'),
('Одяг', 'Футболки, худі та кепки з символікою фільмів та ігор'),
('Кружки та посуд', 'Кружки, склянки та термочашки з тематичними принтами'),
('Постери та арт', 'Постери, артбуки та арт-принти'),
('Репліки та аксесуари', 'Репліки предметів з фільмів та ігор, брелоки, значки'),
('Настільні ігри та пазли', 'Настільні ігри та пазли за мотивами фільмів та ігор');

-- Таблиця Products
INSERT INTO `Products` (`name`, `description`, `price`, `stock_quantity`, `category_id`) VALUES
('Funko Pop! Darth Vader', 'Star Wars. Вінілова фігурка, висота 9,5 см.', 899.00, 25, 1),
('Iron Studios Batman 1/10', 'The Batman (2022). Статуетка з полістоуну, масштаб 1/10.', 6499.00, 4, 2),
('Hot Toys Iron Man Mark LXXXV 1/6', 'Avengers: Endgame. Екшн-фігурка з LED-підсвіткою.', 18999.00, 2, 3),
('Nendoroid Link', 'The Legend of Zelda: Breath of the Wild. Змінні обличчя та аксесуари.', 2299.00, 8, 4),
('Плюшевий Pikachu 30 см', 'Pokémon. М''яка іграшка, офіційна ліцензія.', 799.00, 30, 5),
('Худі Hogwarts', 'Harry Potter. Бавовна, розміри S–XL.', 1499.00, 20, 6),
('Кружка Pip-Boy 400 мл', 'Fallout. Керамічна кружка з принтом.', 449.00, 40, 7),
('Постер Interstellar A2', 'Interstellar. Друк на матовому папері 420×594 мм.', 299.00, 50, 8),
('Медальйон Відьмака', 'The Witcher. Металева репліка з ланцюжком.', 599.00, 35, 9),
('Пазл Elden Ring 1000 елементів', 'Elden Ring. Пазл з офіційним артом гри.', 699.00, 15, 10);

-- Таблиця Orders
INSERT INTO `Orders` (`user_id`, `status`) VALUES
(1, 'completed'),
(2, 'shipped'),
(1, 'pending'),
(3, 'completed'),
(5, 'pending'),
(6, 'shipped'),
(8, 'completed'),
(4, 'cancelled'),
(9, 'shipped'),
(10, 'completed');

-- Таблиця Order_Items
INSERT INTO `Order_Items` (`order_id`, `product_id`, `quantity`, `price_at_purchase`) VALUES
(1, 1, 2, 899.00),
(1, 9, 1, 599.00),
(2, 4, 1, 2299.00),
(3, 3, 1, 18999.00),
(4, 6, 1, 1499.00),
(4, 7, 2, 449.00),
(5, 5, 1, 799.00),
(6, 2, 1, 6499.00),
(7, 8, 3, 299.00),
(8, 10, 1, 699.00),
(9, 1, 1, 899.00),
(10, 4, 1, 2299.00);
