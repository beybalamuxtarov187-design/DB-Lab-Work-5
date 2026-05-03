-- 1. Bazanı aktivləşdiririk
USE `hot sauce`;

-- 2. İndeksi yaradırıq
-- Əgər əvvəlki cəhdində indeks qismən yaradılıbsa, xəta verməməsi üçün əvvəl silirik (opsional)
DROP INDEX IF EXISTS `idx_users_name` ON `users`;

-- İndi indeksi yaradırıq
CREATE INDEX `idx_users_name` ON `users` (`name`);

-- 3. Nəticəni yoxlayırıq
SHOW INDEX FROM `users`;