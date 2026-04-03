/*
===============================================================================
KINO DATABASE SCRIPT
===============================================================================
Bajaruvchi: Nodirbek Gulomov (yoki sizning ismingiz)
Vazifa: "Kino va rejissyorlar" mavzusidagi topshiriqlarni SQL yordamida yechish.
Maqsad: Ma'lumotlar bazasini yaratish, jadvallarni shakllantirish va turli
        murakkablikdagi talablarga doir (JOIN, filtrlash, tartiblash) so'rovlarni 
        yozish va ma'lumotlarni boshqarish.
===============================================================================
*/

-- ============================================================================
-- 1. MA'LUMOTLAR BAZASI VA JADVALLARNI YARATISH
-- ============================================================================

-- Kino bazasini yaratish
CREATE DATABASE kino_db;

-- Rejissyorlar jadvalini yaratish
CREATE TABLE rejissyorlar(
    id SERIAL PRIMARY KEY,    -- Asosiy kalit, avtomatik o'sadigan ID
    ism VARCHAR(50),          -- Rejissyorning ismi
    familiya VARCHAR(50)      -- Rejissyorning familiyasi
);

-- Kinolar jadvalini yaratish
CREATE TABLE kino(
    id SERIAL PRIMARY KEY,                        -- Asosiy kalit, avtomatik o'sadigan ID
    nomi VARCHAR(100),                            -- Kino nomi
    yil INT,                                      -- Kino chiqqan yili
    rejissyor_id INT REFERENCES rejissyorlar(id)  -- Rejissyorlar jadvaliga bog'langan chet el kaliti (Foreign Key)
);


-- ============================================================================
-- 2. DASTLABKI MA'LUMOTLARNI KIRITISH (SEED DATA)
-- ============================================================================

-- Rejissyorlar jadvalini boshlang'ich ma'lumotlar bilan to'ldirish
INSERT INTO rejissyorlar(ism, familiya)
VALUES
    ('Steven', 'Spielberg'),
    ('Christopher', 'Nolan'),
    ('Martin', 'Scorsese');

-- Kino jadvalini boshlang'ich ma'lumotlar bilan to'ldirish
INSERT INTO kino(nomi, yil, rejissyor_id)
VALUES
    ('Jurassic Park', 1993, 1),
    ('Inception', 2010, 2),
    ('Shutter Island', 2010, 3),
    ('E.T.', 1982, 1),
    ('Interstellar', 2014, 2);


-- ============================================================================
-- 3. SQL SO'ROVLAR (QUERIES) VA FILTRLASH
-- ============================================================================

-- Topshiriq 4: Kino nomi bilan rejissyor ism-familiyasi va nashr yilini chiqarish
SELECT 
    k.nomi AS "Kino nomi",
    r.ism AS "Rejissyor ismi",
    r.familiya AS "Rejissyor familiyasi",
    k.yil AS "Nashir yili"
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id;

-- Topshiriq 5: 2010-yilda chiqarilgan barcha kinolar va ularning rejissorlarini chiqarish
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE k.yil = 2010;

-- Topshiriq 6: Barcha rejissyorlar va kinolari (rejissyorda kino bo'lmasa NULL chiqadi)
SELECT *
FROM rejissyorlar r
LEFT JOIN kino k ON r.id = k.rejissyor_id;

-- Topshiriq 7: Faqat kino qilgan rejissyorlar va ularning kinolarini chiqarish
SELECT *
FROM rejissyorlar r
JOIN kino k ON r.id = k.rejissyor_id;

-- Topshiriq 8: Kino nomida 'In' qismi qatnashgan kinolarni izlash
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE LOWER(k.nomi) LIKE '%in%';

-- Topshiriq 9: 1980-yildan oldin chiqarilgan kinolarni filtrlash
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE k.yil < 1980;

-- Topshiriq 10: Kinolarni nomiga ko'ra alfavit (o'sish) tartibida chiqarish 
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
ORDER BY k.nomi ASC;

-- Topshiriq 11: Kinolarni chiqarilgan yiliga ko'ra kamayish (DESC) tartibida chiqarish
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
ORDER BY k.yil DESC;

-- Topshiriq 12: Ismi 'S' harfi bilan boshlanadigan rejissorlar va ularning kinolari
SELECT *
FROM rejissyorlar r
JOIN kino k ON r.id = k.rejissyor_id
WHERE LOWER(r.ism) LIKE 's%';

-- Topshiriq 13: Kino qilmagan rejissyorlar ustuniga "Kinolar mavjud emas" yozuvini chiqarish
SELECT 
    r.*,
    COALESCE(k.nomi, 'Kinolar mavjud emas') AS kino
FROM rejissyorlar r
LEFT JOIN kino k ON r.id = k.rejissyor_id;

-- Topshiriq 14: Eng so'nggi chiqqan 2 ta kinoni chegaralab (LIMIT) chiqarish
SELECT *
FROM kino
ORDER BY yil DESC
LIMIT 2;

-- Topshiriq 15: Faqat 2000-yildan keyin chiqarilgan kinolarni filtrlash
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE k.yil > 2000;

-- Topshiriq 16: Faqat Christopher Nolan kinolari va ularning yili
SELECT k.nomi, k.yil
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE LOWER(r.ism) = 'christopher' AND LOWER(r.familiya) = 'nolan';

-- Topshiriq 17: Faqat Steven Spielberg kinolarini filtrlash
SELECT k.*
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE LOWER(r.ism) = 'steven' AND LOWER(r.familiya) = 'spielberg';

-- Topshiriq 18: Faqat 2010-yildagi kinolarni ko'rsatish (5-shart bilan o'xshash)
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE k.yil = 2010;

-- Topshiriq 19: Faqat 'Interstellar' va 'Inception' kinolarini xos holatda filtrlash
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE LOWER(k.nomi) IN ('interstellar', 'inception');

-- Topshiriq 20: Faqat Martin Scorsese kinolarini chiqarish
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE LOWER(r.ism) = 'martin' AND LOWER(r.familiya) = 'scorsese';

-- Topshiriq 21: Kino nomi 'E.T.' yoki 'Jurassic Park' bo'lganlarini filtrlash
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE LOWER(k.nomi) IN ('e.t.', 'jurassic park');

-- Topshiriq 22: Rejissyor kino qilmagan bo'lsa natija NULL chiqishi (6-shart bilan eyni)
SELECT *
FROM rejissyorlar r
LEFT JOIN kino k ON r.id = k.rejissyor_id;

-- Topshiriq 23: Faqat 2010-yildan keyin chiqarilgan kinolarni ko'rsatish
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE k.yil > 2010;

-- Topshiriq 24: Kino nomida 'Island' so'zi qatnashgan kinolarni filtrlash
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE LOWER(k.nomi) LIKE '%island%';

-- Topshiriq 25: Faqat 1980 va 2000 yillar oralig'ida chiqarilgan kinolarni chiqarish
SELECT *
FROM kino k
JOIN rejissyorlar r ON k.rejissyor_id = r.id
WHERE k.yil BETWEEN 1980 AND 2000;