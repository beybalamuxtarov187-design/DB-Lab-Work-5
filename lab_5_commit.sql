-- 0. Bazanı aktivləşdiririk (Dırnaq işarələrinə diqqət et)
USE `hot sauce`;

-- 1. Əməliyyatdan əvvəl məhsulun qiymətinə baxırıq
-- QEYD: Əgər id=1 olan məhsulun yoxdursa, id-ni öz bazandakı biri ilə dəyiş
SELECT id, name, price FROM products WHERE id = 1;

-- 2. Tranzaksiyanı başladırıq
START TRANSACTION;

-- 3. Qiyməti yeniləyirik (Məsələn, 20.00 edirik)
UPDATE products 
SET price = 20.00 
WHERE id = 1;

-- 4. Dəyişikliyi təsdiqləyirik
COMMIT;

-- 5. Son vəziyyətə baxırıq (Artıq 20.00 olmalıdır)
SELECT id, name, price FROM products WHERE id = 1;