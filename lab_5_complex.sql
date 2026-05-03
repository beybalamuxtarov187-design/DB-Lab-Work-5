-- 1. Bazanı aktivləşdiririk
USE `hot sauce`;

-- TRANZAKSİYA BAŞLAYIR
-- Bu blok daxilindəki bütün əmrlər ya hamısı icra olunacaq, ya da heç biri.
START TRANSACTION;

-- ADDIM 1: Sifariş yaradırıq (User ID: 1 üçün)
INSERT INTO `orders` (`user_id`, `status`) VALUES (1, 'pending');

-- Yaradılan sifarişin ID-sini yadda saxlayırıq ki, detallarda istifadə edək.
SET @last_order_id = LAST_INSERT_ID();

-- ADDIM 2: Sifariş detallarına məhsul əlavə edirik 
-- (Məsələn: Product ID: 3 olan sousdan 2 ədəd alırıq)
INSERT INTO `order_items` (`order_id`, `product_id`, `quantity`, `price_at_purchase`) 
VALUES (@last_order_id, 3, 2, 12.50);

-- ADDIM 3: Məhsulun sayını anbarda 2 ədəd azaldırıq.
UPDATE `products` 
SET `stock_quantity` = `stock_quantity` - 2 
WHERE id = 3;

-- Hər şey uğurludursa, dəyişiklikləri bazaya yazırıq.
COMMIT;

-- Nəticəni yoxlamaq üçün SELECT-lər:
SELECT * FROM `orders` ORDER BY id DESC LIMIT 1;
SELECT * FROM `order_items` WHERE order_id = @last_order_id;
SELECT * FROM `products` WHERE id = 3;