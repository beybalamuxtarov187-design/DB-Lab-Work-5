-- 1. Bazanı aktivləşdiririk
USE `hot sauce`;

-- =====================================================
-- A) İNDEKSDƏN ƏVVƏL (BEFORE)
-- =====================================================
-- Bu sorğunu seç və Alt + Enter (və ya Alt + X) bas. 
-- "type" sütununda "ALL" görəcəksən. Skrinşot al.
EXPLAIN SELECT * FROM `products` WHERE `price` = 320.00;


-- =====================================================
-- B) İNDEKSİN YARADILMASI
-- =====================================================
-- Bu sətri icra et ki, sürətləndirici yaransın.
CREATE INDEX `idx_products_price` ON `products` (`price`);


-- =====================================================
-- C) İNDEKSDƏN SONRA (AFTER)
-- =====================================================
-- İndi eyni sorğunu yenidən analiz et.
-- "type" sütunu "ref" olacaq, "key" isə indeksi göstərəcək. Skrinşot al.
EXPLAIN SELECT * FROM `products` WHERE `price` = 320.00;