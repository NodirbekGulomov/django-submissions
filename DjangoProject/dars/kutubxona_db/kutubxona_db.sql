/* =========================================================================
   Ma'lumotlar bazasi: kutubxona_db
   Tavsif: Kutubxona tizimi uchun ma'lumotlar bazasini yaratish va boshqarish.
   ========================================================================= */

-- 1. Kutubxona ma'lumotlar bazasini yaratish
-- CREATE DATABASE kutubxona_db;

/* =========================================================================
   DDL - Jadvallarni yaratish
   ========================================================================= */

-- 2. Kitoblar jadvalini yaratish
CREATE TABLE kitoblar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR,
    muallif VARCHAR,
    yil INT,
    janr VARCHAR,
    sahifalar_soni INT,
    narx DECIMAL(8, 2),
    mavjud BOOLEAN,
    til VARCHAR(20)
);

/* =========================================================================
   DML - Ma'lumotlarni kiritish
   ========================================================================= */

-- 3. Jadvalga dastlabki ma'lumotlarni qo'shish
INSERT INTO kitoblar (
    nomi, muallif, yil, janr, sahifalar_soni, narx, mavjud, til
) VALUES
    ('Shaytanat', 'Abdulla Qodiriy', 1927, 'Roman', 300, 45000, true, 'O‘zbek'),
    ('Alkimyogar', 'Paulo Coelho', 1988, 'Fantastika', 180, 60000, true, 'Ingliz'),
    ('Otgan kunlar', 'Sadriddin Ayni', 1910, 'Roman', 250, 35000, false, 'O‘zbek'),
    ('Dunyo tarixi', 'Yuval Noah Harari', 2014, 'Tarix', 500, 90000, true, 'Ingliz'),
    ('Qizil olma', 'Samiha Zafar', 2020, 'Detektiv', 200, 40000, true, 'O‘zbek'),
    ('Hayotning ma’nosi', 'Viktor Frankl', 1946, 'Psixologiya', 220, 55000, false, 'Nemis'),
    ('Fahrenheit 451', 'Ray Bradbury', 1953, 'Fantastika', 150, 50000, true, 'Ingliz'),
    ('Sevgi va do‘stlik', 'Malika Rasulova', 2018, 'Roman', 210, 38000, true, 'O‘zbek');

/* =========================================================================
   DQL - Ma'lumotlarni o'qish va tahlil qilish
   ========================================================================= */

-- 4.1 Barcha kitoblarni chiqarish
SELECT * 
FROM kitoblar;

-- 4.2 Faqat nomi va muallifni chiqarish
SELECT nomi, muallif 
FROM kitoblar;

-- 4.3 200 sahifadan ko'p kitoblarni topish
SELECT * 
FROM kitoblar 
WHERE sahifalar_soni > 200;

-- 4.4 Narxi 50000 dan kam kitoblarni chiqarish
SELECT * 
FROM kitoblar 
WHERE narx < 50000;

-- 4.5 Mavjud bo'lgan kitoblarni chiqarish
SELECT * 
FROM kitoblar 
WHERE mavjud = true;

-- 4.6 Janri 'Roman' bo'lgan kitoblarni chiqarish
SELECT * 
FROM kitoblar 
WHERE janr = 'Roman';

-- 4.7 Muallif nomi 'A' harfi bilan boshlanadigan kitoblarni topish
SELECT * 
FROM kitoblar 
WHERE muallif LIKE 'A%';

-- 4.8 Til bo'yicha filtrlash: faqat 'O‘zbek' tilidagi kitoblar
SELECT * 
FROM kitoblar 
WHERE til = 'O‘zbek';

-- 4.9 Narxi bo'yicha kamayish tartibida saralash
SELECT * 
FROM kitoblar 
ORDER BY narx DESC;

-- 4.10 Yil bo'yicha o'sish tartibida saralash
SELECT * 
FROM kitoblar 
ORDER BY yil ASC;

-- 4.11 Eng yangi 3 ta kitobni chiqarish
SELECT * 
FROM kitoblar 
ORDER BY yil DESC 
LIMIT 3;

-- 4.12 2 ta kitobni tashlab keyingi 3 tasini chiqarish (LIMIT + OFFSET)
SELECT * 
FROM kitoblar 
LIMIT 3 OFFSET 2;

-- 4.13 Jami kitoblar sonini hisoblash
SELECT COUNT(*) AS jami_kitoblar 
FROM kitoblar;

-- 4.14 O'rtacha sahifalar sonini hisoblash
SELECT AVG(sahifalar_soni) AS ortacha_sahifalar 
FROM kitoblar;

-- 4.15 Eng qimmat va eng arzon kitobni topish
SELECT MAX(narx) AS eng_qimmat_kitob, 
       MIN(narx) AS eng_arzon_kitob 
FROM kitoblar;

-- 4.16 Jami narxni hisoblash
SELECT SUM(narx) AS umumiy_qiymat 
FROM kitoblar;

-- 4.17 Har bir janr bo'yicha kitoblar sonini chiqarish
SELECT janr, COUNT(*) AS janrdagi_kitoblar_soni 
FROM kitoblar 
GROUP BY janr;

-- 4.18 Har bir muallif bo'yicha o'rtacha narxni hisoblash
SELECT muallif, AVG(narx) AS ortacha_narx_qiymati 
FROM kitoblar 
GROUP BY muallif;

-- 4.19 Faqat jami sahifalari 200 dan yuqori bo'lgan janrlarni chiqarish
SELECT janr, SUM(sahifalar_soni) AS jami_sahifalar 
FROM kitoblar 
GROUP BY janr 
HAVING SUM(sahifalar_soni) > 200;

-- 4.20 1 tadan kam kitob bo'lgan mualliflarni chiqarish
SELECT muallif, COUNT(*) AS kitoblar_soni 
FROM kitoblar 
GROUP BY muallif 
HAVING COUNT(*) < 1;

/* =========================================================================
   DML & DDL - O'zgartirish, o'chirish va jadval strukturasini yangilash
   ========================================================================= */

-- 4.21 Mavjudligi false bo'lgan kitoblarni mavjud = true qilib yangilash
UPDATE kitoblar 
SET mavjud = true 
WHERE mavjud = false;

-- 4.22 Narxi 40000 dan kam kitoblarni narxini 45000 ga oshirish
UPDATE kitoblar 
SET narx = 45000 
WHERE narx < 40000;

-- 4.23 Yil 1950 dan oldingi kitoblarni o'chirish
DELETE FROM kitoblar 
WHERE yil < 1950;

-- 4.24 Yangi ustun qo'shish: format (varchar)
ALTER TABLE kitoblar 
ADD COLUMN format VARCHAR(20);

-- 4.25 Barcha kitoblar uchun formatni 'qog‘oz' qilib yangilash
UPDATE kitoblar 
SET format = 'qog‘oz';

-- 4.26 Sahifalar soni 300 dan yuqori bo'lgan kitoblarni yig'ib alias nom berish
SELECT nomi AS "uzun kitoblar", 
       sahifalar_soni 
FROM kitoblar 
WHERE sahifalar_soni > 300;