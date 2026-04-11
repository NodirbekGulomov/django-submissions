-- =========================================================================================
-- 1-QISM: BAZANI YARATISH VA ULANISH
-- =========================================================================================

-- "kutubxona_db" nomli ma'lumotlar bazasini yaratish
CREATE DATABASE kutubxona_db;

-- =========================================================================================
-- 2-QISM: JADVALLARNI YARATISH
-- =========================================================================================

-- 1. Kitoblar haqida asosiy ma'lumot saqlovchi jadval
CREATE TABLE kitob (
    kitob_id INT PRIMARY KEY,
    nomi VARCHAR(100) NOT NULL,
    nashr_yili INT,
    janr VARCHAR(50),
    sahifalar_soni INT
);

-- 2. Mualliflar haqida asosiy ma'lumot saqlovchi jadval
CREATE TABLE muallif (
    muallif_id INT PRIMARY KEY,
    ism VARCHAR(50) NOT NULL,
    familiya VARCHAR(50) NOT NULL,
    tugilgan_yil INT,
    mamlakat VARCHAR(50)
);

-- 3. Kitob va Mualliflarni bog'lovchi Many-to-Many (Ko'pga-Ko'p) munosabat jadvali
CREATE TABLE kitob_muallif (
    kitob_id INT REFERENCES kitob(kitob_id) ON DELETE CASCADE,
    muallif_id INT REFERENCES muallif(muallif_id) ON DELETE CASCADE,
    
    -- Bir xil kitob va muallif qayta kiritilishining oldini olish uchun yagona kalit qoidasi:
    PRIMARY KEY (kitob_id, muallif_id)
);


-- =========================================================================================
-- 3-QISM: MA'LUMOTLARNI KIRITISH
-- =========================================================================================

-- Kitoblar jadvalini to'ldirish
INSERT INTO kitob (kitob_id, nomi, nashr_yili, janr, sahifalar_soni) VALUES
    (1, 'Dasturlash Asoslari',       2020, 'Texnologiya', 350),
    (2, 'Ma’lumotlar Bazalari',      2021, 'Texnologiya', 280),
    (3, 'Web Dasturlash',            2019, 'Texnologiya', 420),
    (4, 'Python Avtomatlashtirish',  2022, 'Texnologiya', 300),
    (5, 'Ona Tili Qoidalari',        2018, 'Adabiyot',    200);

-- Mualliflar jadvalini to'ldirish
INSERT INTO muallif (muallif_id, ism, familiya, tugilgan_yil, mamlakat) VALUES
    (1, 'Ali',     'Karimov',      1985, 'O‘zbekiston'),
    (2, 'Nilufar', 'Toshpulatova', 1990, 'O‘zbekiston'),
    (3, 'Sardor',  'Jalolov',      1982, 'O‘zbekiston'),
    (4, 'Shahlo',  'Xolmatova',    1975, 'O‘zbekiston');

-- Many-to-Many bog'lanish parametrlarini yozish
INSERT INTO kitob_muallif (kitob_id, muallif_id)
VALUES (1, 1), (2, 1), (2, 2), (3, 3), (4, 2), (5, 4);


-- =========================================================================================
-- 4-QISM: MA'LUMOTLARNI CHIQARISH VA SO'RASh
-- =========================================================================================

-- 8.a - Har bir kitob va uning mualliflarini ko‘rsatish
SELECT 
    k.nomi AS "Kitob Nomi",
    m.ism AS "Muallif Ismi",
    m.familiya AS "Muallif Familiyasi"
FROM kitob k
JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
JOIN muallif m ON km.muallif_id = m.muallif_id;

-- 8.b - Faqat muallifi mavjud bo‘lgan kitoblarni chiqarish
SELECT DISTINCT 
    k.nomi AS "Kitob Nomi"
FROM kitob k
JOIN kitob_muallif km ON k.kitob_id = km.kitob_id;

-- 8.c - Bitta ayni muallifga tegishli barcha kitoblarni ko‘rsatish
SELECT 
    k.nomi AS "Kitob Nomi"
FROM kitob k
JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
JOIN muallif m ON km.muallif_id = m.muallif_id
WHERE m.ism = 'Ali' 
  AND m.familiya = 'Karimov';

-- 8.d - Har bir muallif va uning qalamiga mansub kitoblar sonini aniqlash
SELECT 
    m.ism AS "Muallif Ismi",
    m.familiya AS "Muallif Familiyasi",
    COUNT(km.kitob_id) AS "Kitoblar Soni"
FROM muallif m
JOIN kitob_muallif km ON m.muallif_id = km.muallif_id
GROUP BY m.muallif_id, m.ism, m.familiya;

-- 8.e - 2020 yildan keyin nashr qilingan kitoblarni va ularning mualliflarini ko‘rsatish
SELECT 
    k.nomi AS "Kitob Nomi",
    k.nashr_yili AS "Nashr Yili",
    m.ism AS "Muallif Ismi",
    m.familiya AS "Muallif Familiyasi"
FROM kitob k
JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
JOIN muallif m ON km.muallif_id = m.muallif_id
WHERE k.nashr_yili > 2020;

-- 8.f - Kitoblarni sahifalar soni bo‘yicha kamayish (DESC) tartibidagi o'rni
SELECT 
    k.nomi AS "Kitob Nomi",
    k.sahifalar_soni AS "Sahifalar Soni",
    m.ism AS "Muallif Ismi",
    m.familiya AS "Muallif Familiyasi"
FROM kitob k
JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
JOIN muallif m ON km.muallif_id = m.muallif_id
ORDER BY k.sahifalar_soni DESC;

-- 8.g - Muallifning tug‘ilgan yilini hisobga olgan holda ko'rsatkichlar
SELECT 
    m.ism AS "Muallif Ismi",
    m.familiya AS "Muallif Familiyasi",
    m.tugilgan_yil AS "Muallif Tugilgan Yili",
    COUNT(km.kitob_id) AS "Kitoblar Soni"
FROM muallif m
JOIN kitob_muallif km ON m.muallif_id = km.muallif_id
GROUP BY m.muallif_id, m.ism, m.familiya, m.tugilgan_yil;

-- 8.h - Faqat ma'lum bir janr ("Texnologiya") oid kitoblarni ajratish
SELECT 
    k.nomi AS "Kitob Nomi",
    k.janr AS "Janr",
    m.ism AS "Muallif Ismi",
    m.familiya AS "Muallif Familiyasi"
FROM kitob k
JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
JOIN muallif m ON km.muallif_id = m.muallif_id
WHERE k.janr = 'Texnologiya';

-- 8.i - Bitta kitobda nechta muallif bo'lsa ularni vergul bilan ('STRING_AGG') ajratib bitta qator qilish
SELECT 
    k.nomi AS "Kitob Nomi",
    STRING_AGG(m.ism || ' ' || m.familiya, ', ' ORDER BY m.ism, m.familiya) AS "Mualliflar"
FROM kitob k
JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
JOIN muallif m ON km.muallif_id = m.muallif_id
GROUP BY k.kitob_id, k.nomi;

-- 8.j - Faqatgina YAGONA muallif tomonidan yozilgan kitoblarni konsolga chiqarish
SELECT 
    k.nomi AS "Kitob Nomi",
    STRING_AGG(m.ism || ' ' || m.familiya, ', ' ORDER BY m.ism, m.familiya) AS "Muallif"
FROM kitob k
JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
JOIN muallif m ON km.muallif_id = m.muallif_id
GROUP BY k.kitob_id, k.nomi
HAVING COUNT(m.muallif_id) = 1;