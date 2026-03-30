/* =========================================================================
   Ma'lumotlar bazasi: talabalar_db
   Tavsif: Talabalar tizimi uchun ma'lumotlar bazasini yaratish va boshqarish.
   ========================================================================= */

-- 1. Ma'lumotlar bazasini yaratish
-- CREATE DATABASE talabalar_db;

/* =========================================================================
   DDL (Data Definition Language) - Jadvallarni yaratish
   ========================================================================= */

-- 2. Talabalar jadvalini yaratish
CREATE TABLE talabalar (
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50),
    familiya VARCHAR(50),
    yosh INT,
    kurs INT,
    ortacha_baho DECIMAL(4, 1),
    stipendiya INT,
    yonalish VARCHAR(20)
);

/* =========================================================================
   DML (Data Manipulation Language) - Ma'lumotlarni kiritish
   ========================================================================= */

-- 3. Jadvalga dastlabki ma'lumotlarni qo'shish
INSERT INTO talabalar (
    ism, familiya, yosh, kurs, ortacha_baho, stipendiya, yonalish
) VALUES 
    ('Ali', 'Valiyev', 20, 2, 85.5, 500000, 'Dasturlash'),
    ('Vali', 'Aliyev', 22, 3, 70.0, 300000, 'Matematika'),
    ('Sami', 'Karimov', 19, 1, 90.2, 600000, 'Dasturlash'),
    ('Laylo', 'Tursunova', 21, 3, 88.8, 550000, 'Fizika'),
    ('Jasur', 'Xolmatov', 23, 4, 60.5, 200000, 'Matematika'),
    ('Malika', 'Rasulova', 20, 2, 95.0, 700000, 'Dasturlash'),
    ('Aziz', 'Qodirov', 22, 3, 77.7, 350000, 'Fizika'),
    ('Dilnoza', 'Saidova', 21, 2, 82.3, 400000, 'Dasturlash');

/* =========================================================================
   DQL (Data Query Language) - Ma'lumotlarni o'qish va tahlil qilish
   ========================================================================= */

-- 4.1 Barcha talabalarni chiqarish
SELECT * 
FROM talabalar;

-- 4.2 Faqat ism va familiyani chiqarish
SELECT ism, familiya 
FROM talabalar;

-- 4.3 Yoshi 21 dan katta talabalarni topish
SELECT * 
FROM talabalar 
WHERE yosh > 21;

-- 4.4 Kursi 2 bo'lgan talabalarni chiqarish
SELECT * 
FROM talabalar 
WHERE kurs = 2;

-- 4.5 O'rtacha baho 80 dan yuqori bo'lganlarni chiqarish
SELECT * 
FROM talabalar 
WHERE ortacha_baho > 80;

-- 4.6 Yo'nalishi 'Dasturlash' bo'lganlarni chiqarish
SELECT * 
FROM talabalar 
WHERE yonalish = 'Dasturlash';

-- 4.7 Familiyasi 'ov' bilan tugaydigan talabalarni topish
SELECT * 
FROM talabalar 
WHERE familiya LIKE '%ov';

-- 4.8 Ismi 'A' harfi bilan boshlanadigan talabalarni chiqarish
SELECT * 
FROM talabalar 
WHERE ism LIKE 'A%';

-- 4.9 Stipendiyasi 400000 dan katta bo'lganlarni kamayish tartibida chiqarish
SELECT * 
FROM talabalar 
WHERE stipendiya > 400000 
ORDER BY stipendiya DESC;

-- 4.10 O'rtacha baho bo'yicha o'sish tartibida saralash
SELECT * 
FROM talabalar 
ORDER BY ortacha_baho ASC;

-- 4.11 Eng yuqori 3 ta bahoga ega talabani chiqarish
SELECT * 
FROM talabalar 
ORDER BY ortacha_baho DESC 
LIMIT 3;

-- 4.12 2 ta talabani tashlab keyingi 3 tasini chiqarish
SELECT * 
FROM talabalar 
LIMIT 3 OFFSET 2;

-- 4.13 Barcha talabalar sonini hisoblash
SELECT COUNT(*) AS talabalar_soni 
FROM talabalar;

-- 4.14 O'rtacha bahoni hisoblash
SELECT AVG(ortacha_baho) AS umumiy_ortacha_baho 
FROM talabalar;

-- 4.15 Eng yuqori va eng past bahoni topish
SELECT MAX(ortacha_baho) AS eng_yuqori_baho, 
       MIN(ortacha_baho) AS eng_past_baho 
FROM talabalar;

-- 4.16 Jami stipendiya summasini hisoblash
SELECT SUM(stipendiya) AS jami_stipendiya 
FROM talabalar;

-- 4.17 Har bir yo'nalish bo'yicha talabalar sonini chiqarish
SELECT yonalish, COUNT(*) AS talabalar_soni 
FROM talabalar 
GROUP BY yonalish;

-- 4.18 Har bir kurs bo'yicha o'rtacha bahoni hisoblash
SELECT kurs, AVG(ortacha_baho) AS kurs_ortacha_bahosi 
FROM talabalar 
GROUP BY kurs;

-- 4.19 Faqat o'rtacha bahosi 80 dan yuqori bo'lgan yo'nalishlarni chiqarish
SELECT yonalish, AVG(ortacha_baho) AS yonalish_ortacha_bahosi 
FROM talabalar 
GROUP BY yonalish 
HAVING AVG(ortacha_baho) > 80;

-- 4.20 2 tadan kam talaba bo'lgan yo'nalishlarni chiqarish
SELECT yonalish, COUNT(*) AS talabalar_soni 
FROM talabalar 
GROUP BY yonalish 
HAVING COUNT(*) < 2;

/* =========================================================================
   DML & DDL - O'zgartirish, o'chirish va jadval strukturasini yangilash
   ========================================================================= */

-- 4.21 Stipendiyasi 300000 dan kam bo'lgan talabalar stipendiyasini 350000 ga yangilash
UPDATE talabalar 
SET stipendiya = 350000 
WHERE stipendiya < 300000;

-- 4.22 Yo'nalishi 'Matematika' bo'lgan va bahosi 70 dan past talabalarni o'chirish
DELETE FROM talabalar 
WHERE yonalish = 'Matematika' 
  AND ortacha_baho < 70;

-- 4.23 E.164 standarti orqali yangi ustun qo'shish: telefon (varchar formatda)
ALTER TABLE talabalar 
ADD COLUMN telefon VARCHAR(15);

-- 4.24 Barcha talabalar uchun telefon qiymatini 'nomalum' qilib yangilash
UPDATE talabalar 
SET telefon = 'nomalum';

-- 4.25 O'rtacha baho 90 dan yuqori bo'lgan talabalarni "a'lochi" deb nomlash
SELECT ism, 
       familiya, 
       ortacha_baho AS "a'lochi"
FROM talabalar 
WHERE ortacha_baho > 90;