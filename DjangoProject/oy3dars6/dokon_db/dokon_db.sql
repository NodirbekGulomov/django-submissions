-- 1. Ma'lumotlar bazasini yaratish
CREATE DATABASE dokon_db;

-- 2. "mahsulotlar" jadvalini yaratish
CREATE TABLE mahsulotlar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(50),
    kategoriya VARCHAR(50),
    narxi DECIMAL(9, 2),
    mavjud_soni INT,
    sotilgan_soni INT,
    reyting DECIMAL(2, 1),
    chegirma DECIMAL(2, 0),
    yetkazib_berish_bepul BOOLEAN
);

-- 3. Jadvalga boshlang'ich ma'lumotlarni qo'shish
INSERT INTO mahsulotlar (nomi, kategoriya, narxi, mavjud_soni, sotilgan_soni, reyting, chegirma, yetkazib_berish_bepul)
VALUES 
    ('Smartfon A1', 'Elektronika', 1200000, 50, 200, 4.5, 10, true),
    ('Noutbuk B2', 'Elektronika', 3500000, 20, 35, 4.7, 15, false),
    ('Kiyim C1', 'Moda', 250000, 100, 60, 4.3, 5, true),
    ('Krossovka D3', 'Moda', 180000, 80, 40, 4.1, 0, true),
    ('Kitob E5', 'Adabiyot', 50000, 200, 150, 4.9, 0, true),
    ('Planshet F6', 'Elektronika', 800000, 30, 25, 4.2, 10, false),
    ('Sham C7', 'Uy', 15000, 500, 300, 4.0, 0, true),
    ('Stol G8', 'Uy', 120000, 40, 15, 3.9, 5, false);

-- 4. So'rovlar bo'limi

-- Barcha mahsulotlarni chiqarish
SELECT * FROM mahsulotlar;

-- Faqat nomi, kategoriya va narxini chiqarish
SELECT nomi, kategoriya, narxi 
FROM mahsulotlar;

-- Narxi 200,000 dan yuqori mahsulotlarni topish
SELECT * 
FROM mahsulotlar 
WHERE narxi > 200000;

-- Mavjud soni 50 dan kam mahsulotlarni chiqarish
SELECT * 
FROM mahsulotlar 
WHERE mavjud_soni < 50;

-- Reytingi 4 dan yuqori bo'lgan mahsulotlarni chiqarish
SELECT * 
FROM mahsulotlar 
WHERE reyting > 4;

-- Yetkazib berish bepul bo'lgan mahsulotlarni chiqarish
SELECT * 
FROM mahsulotlar 
WHERE yetkazib_berish_bepul = true;

-- Nomi 'K' harfi bilan boshlanadigan mahsulotlarni chiqarish
SELECT * 
FROM mahsulotlar 
WHERE nomi LIKE 'K%';

-- Narx bo'yicha kamayish tartibida saralash
SELECT * 
FROM mahsulotlar 
ORDER BY narxi DESC;

-- Reyting bo'yicha o'sish tartibida saralash
SELECT * 
FROM mahsulotlar 
ORDER BY reyting ASC;

-- Eng yuqori sotilgan 3 ta mahsulotni chiqarish
SELECT * 
FROM mahsulotlar 
ORDER BY sotilgan_soni DESC 
LIMIT 3;

-- Limit va offset ishlatib, 2 ta mahsulotni tashlab keyingi 3 tasini chiqarish
SELECT * 
FROM mahsulotlar 
LIMIT 3 OFFSET 2;

-- Jami mahsulotlar sonini hisoblash
SELECT COUNT(*) AS "Jami mahsulotlar soni" 
FROM mahsulotlar;

-- O'rtacha narx va reytingni hisoblash
SELECT 
    AVG(narxi) AS "Mahsulotlarning o'rtacha narxi", 
    AVG(reyting) AS "Mahsulotlarning o'rtacha reytingi" 
FROM mahsulotlar;

-- Eng qimmat va eng arzon mahsulotni topish
SELECT * FROM mahsulotlar
WHERE narxi = (SELECT MAX(narxi) FROM mahsulotlar) OR narxi = (SELECT MIN(narxi) FROM mahsulotlar);

-- Jami sotilgan soni summasini hisoblash
SELECT SUM(sotilgan_soni) AS "Sotilgan mahsulotlarning jami soni" 
FROM mahsulotlar;

-- Har bir kategoriya bo'yicha mahsulotlar sonini chiqarish
SELECT
    kategoriya AS "Mahsulotlarning kategoriyasi",
    COUNT(*) AS "Mahsulotlarning soni" 
FROM mahsulotlar 
GROUP BY kategoriya;

-- Har bir kategoriya bo'yicha o'rtacha narxni hisoblash
SELECT
    kategoriya AS "Mahsulotlarning kategoriyasi",
    AVG(narxi) AS "Mahsulotlarning o'rtacha narxi" 
FROM mahsulotlar 
GROUP BY kategoriya;

-- Faqat o'rtacha reytingi 4.5 dan yuqori bo'lgan kategoriyalarni chiqarish
SELECT
    kategoriya AS "Mahsulotlarning kategoriyasi",
    AVG(reyting) AS "Mahsulotlarning o'rtacha reytingi"
FROM mahsulotlar 
GROUP BY kategoriya 
HAVING AVG(reyting) > 4.5;

-- 1 tadan kam mahsulot bo'lgan kategoriyalarni chiqarish
SELECT
    kategoriya AS "Mahsulotlarning kategoriyasi",
    COUNT(*) AS "Mahsulotlarning soni"
FROM mahsulotlar 
GROUP BY kategoriya 
HAVING COUNT(*) < 1;

-- Mavjud soni 20 dan kam bo'lgan mahsulotlarni 50 ga yangilash
UPDATE mahsulotlar 
SET mavjud_soni = 50 
WHERE mavjud_soni < 20;

-- Chegirmasi 0 bo'lgan mahsulotlarga 5% chegirma qo'shish
UPDATE mahsulotlar 
SET chegirma = 5 
WHERE chegirma = 0;

-- Reytingi 4 dan past mahsulotlarni o'chirish
DELETE FROM mahsulotlar 
WHERE reyting < 4;

-- Yangi ustun qo'shish: yetkazib_berish_vaqti
ALTER TABLE mahsulotlar 
ADD COLUMN yetkazib_berish_vaqti VARCHAR(20);

-- Barcha mahsulotlar uchun yetkazib_berish_vaqti ni '3-5 kun' qilib yangilash
UPDATE mahsulotlar 
SET yetkazib_berish_vaqti = '3-5 kun';

-- Sotilgan soni 100 dan yuqori bo'lgan mahsulotlarni alohida chiqarish va alias bilan nomlash
SELECT nomi AS "eng ommabop", sotilgan_soni 
FROM mahsulotlar 
WHERE sotilgan_soni > 100;

-- 5. ALTER TABLE bo'yicha cheklovlar va o'zgartirishlar

-- Mahsulotlar jadvaliga yangi ustun qo'shish (brend) va barcha qiymatlarni 'nomalum' qilib yangilash
ALTER TABLE mahsulotlar 
ADD COLUMN brend VARCHAR(20);

UPDATE mahsulotlar 
SET brend = 'nomalum';

-- Narx ustunini decimal(10,2) tipiga o'zgartirish
ALTER TABLE mahsulotlar 
ALTER COLUMN narxi TYPE DECIMAL(10, 2);

-- Kategoriya ustunini NOT NULL qilib cheklov qo'shish
ALTER TABLE mahsulotlar 
ALTER COLUMN kategoriya SET NOT NULL;

-- Yangi ustun qo'shish: ombor_id, default qiymat 0
ALTER TABLE mahsulotlar 
ADD COLUMN ombor_id INT DEFAULT 0;

-- Sotilgan soni ustunini NOT NULL qilib yangilash
ALTER TABLE mahsulotlar 
ALTER COLUMN sotilgan_soni SET NOT NULL;

-- Yetkazib berish bepul ustunini default qiymatini false qilib o'zgartirish
ALTER TABLE mahsulotlar 
ALTER COLUMN yetkazib_berish_bepul SET DEFAULT false;

-- Yangi ustun qo'shish: yaratilgan_sana, default qiymati CURRENT_DATE
ALTER TABLE mahsulotlar 
ADD COLUMN yaratilgan_sana DATE DEFAULT CURRENT_DATE;

-- Chegirma ustunini o'chirish
ALTER TABLE mahsulotlar 
DROP COLUMN chegirma;

-- Nomi ustuniga UNIQUE cheklov qo'shish
ALTER TABLE mahsulotlar 
ADD CONSTRAINT maxsulot_nomi_unique UNIQUE (nomi);

-- Reyting ustuniga CHECK cheklov qo'shish (0 dan 5 gacha)
ALTER TABLE mahsulotlar 
ADD CONSTRAINT reyting_check CHECK (reyting >= 0 AND reyting <= 5);