-- 1. Ma'lumotlar bazasini yaratish
CREATE DATABASE kinoteatr_db;

-- ==========================================
-- JADVALLAR VA MA'LUMOTLAR
-- ==========================================

-- 2. Filmlar jadvalini yaratish
CREATE TABLE filmlar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(30),
    janr VARCHAR(20),
    davomiylik INT,
    chipta_narxi NUMERIC(10, 2)
);

-- 3. Jadvalni ma'lumotlar bilan to'ldirish
INSERT INTO filmlar (nomi, janr, davomiylik, chipta_narxi)
VALUES 
    ('Avatar', 'fantastika', 180, 50000),
    ('Titanic', 'drama', 195, 45000),
    ('Interstellar', 'fantastika', 170, 60000),
    ('Joker', 'drama', 120, 40000),
    ('Sherlok', 'detektiv', 110, 35000),
    ('Fast & Furious', 'action', 140, 55000),
    ('Home Alone', 'komediya', 100, 30000);

-- ==========================================
-- ASOSIY SO'ROVLAR (QUERIES)
-- ==========================================

-- 1. Barcha filmlar ro'yxati
SELECT *
FROM filmlar;

-- 2. Filmlarning nomi va janri
SELECT 
    nomi, 
    janr
FROM filmlar;

-- 3. Faqat "fantastika" janridagi filmlar
SELECT *
FROM filmlar
WHERE janr = 'fantastika';

-- ==========================================
-- AGREGAT FUNKSIYALAR
-- ==========================================

-- 4. Umumiy filmlar soni
SELECT COUNT(*)
FROM filmlar;

-- 5. Barcha filmlarning chipta narxlari yig'indisi
SELECT SUM(chipta_narxi)
FROM filmlar;

-- 6. Chiptalarning o'rtacha narxi
SELECT AVG(chipta_narxi)
FROM filmlar;

-- 7. Eng qimmat chipta narxi
SELECT MAX(chipta_narxi)
FROM filmlar;

-- 8. Eng arzon chipta narxi
SELECT MIN(chipta_narxi)
FROM filmlar;

-- ==========================================
-- GURUHLASH (GROUP BY) VA FILTRLASH (HAVING)
-- ==========================================

-- 9. Janrlar bo'yicha filmlar soni
SELECT 
    janr, 
    COUNT(*)
FROM filmlar
GROUP BY janr;

-- 10. Janrlar bo'yicha chipta narxlari yig'indisi
SELECT 
    janr, 
    SUM(chipta_narxi)
FROM filmlar
GROUP BY janr;

-- 11. Janrlar bo'yicha o'rtacha chipta narxi
SELECT 
    janr, 
    AVG(chipta_narxi)
FROM filmlar
GROUP BY janr;

-- 12. Janrlar bo'yicha eng yuqori chipta narxi
SELECT 
    janr, 
    MAX(chipta_narxi)
FROM filmlar
GROUP BY janr;

-- 13. Janrlar bo'yicha filmlar soni (9 Takroriy)
SELECT 
    janr, 
    COUNT(*)
FROM filmlar
GROUP BY janr;

-- 14. Filmlar soni 2 tadan ko'p bo'lgan janrlar
SELECT janr
FROM filmlar
GROUP BY janr
HAVING COUNT(*) > 2;

-- 15. Umumiy chipta narxi 100,000 dan oshadigan janrlar
SELECT 
    janr, 
    SUM(chipta_narxi)
FROM filmlar
GROUP BY janr
HAVING SUM(chipta_narxi) > 100000;

-- 16. Eng ko'p filmga ega bo'lgan bitta janr
SELECT 
    janr, 
    COUNT(*)
FROM filmlar
GROUP BY janr
ORDER BY COUNT(*) DESC
LIMIT 1;

-- 17. O'rtacha chipta narxi eng yuqori bo'lgan bitta janr
SELECT 
    janr, 
    AVG(chipta_narxi) AS avg_narxi
FROM filmlar
GROUP BY janr
ORDER BY avg_narxi DESC
LIMIT 1;

-- 18. Filmlar soni 1 tadan kam bo'lgan janrlar
SELECT 
    janr, 
    COUNT(*)
FROM filmlar
GROUP BY janr
HAVING COUNT(*) < 1;