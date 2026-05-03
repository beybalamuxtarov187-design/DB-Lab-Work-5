-- 0. Bazanı aktivləşdiririk
USE `hot sauce`;

-- 1. Əməliyyatdan əvvəl məhsulun qiymətinə baxırıq (Məsələn, ID: 2 olan sous)
SELECT id, name, price FROM products WHERE id = 2;

-- 2. Tranzaksiyanı başladırıq
START TRANSACTION;

-- 3. Səhvən qiyməti çox yüksək edirik (Məsələn, 999.00)
UPDATE products 
SET price = 999.00 
WHERE id = 2;

-- 4. Tranzaksiya daxilində yoxlayırıq (Burada 999.00 görəcəksən)
SELECT id, name, price FROM products WHERE id = 2;

-- 5. Səhvi anlayıb dəyişikliyi ləğv edirik
ROLLBACK;

-- 6. ROLLBACK-dən sonra yoxlayırıq (Qiymət köhnə halına qayıtmalıdır)
SELECT id, name, price FROM products WHERE id = 2;