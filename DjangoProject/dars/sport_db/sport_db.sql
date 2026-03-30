/* =========================================================================
   Ma'lumotlar bazasi: sport_db
   Tavsif: Sport turnirlari tizimi uchun ma'lumotlar bazasini yaratish.
   ========================================================================= */

-- 1. Sport ma'lumotlar bazasini yaratish
-- CREATE DATABASE sport_db;

/* =========================================================================
   DDL - Jadvallarni yaratish
   ========================================================================= */

-- 2. Musobaqalar jadvalini yaratish
CREATE TABLE musobaqalar (
    id SERIAL PRIMARY KEY,
    sport_turi VARCHAR(20),
    jamoa_nomi VARCHAR(20),
    chempionat VARCHAR(20),
    yili INT,
    ochkolari INT,
    gol_soni INT,
    maglubiyatlar_soni INT,
    uy_ziyorati BOOLEAN
);

/* =========================================================================
   DML - Ma'lumotlarni kiritish
   ========================================================================= */

-- 3. Jadvalga dastlabki ma'lumotlarni qo'shish
INSERT INTO musobaqalar (
    sport_turi, jamoa_nomi, chempionat, yili, ochkolari, gol_soni, maglubiyatlar_soni, uy_ziyorati
) VALUES 
    ('Futbol', 'Real Madrid', 'La Liga', 2023, 82, 95, 10, true),
    ('Futbol', 'Barcelona', 'La Liga', 2023, 78, 88, 12, false),
    ('Basketbol', 'Lakers', 'NBA', 2023, 60, 2300, 22, true),
    ('Basketbol', 'Celtics', 'NBA', 2023, 58, 2250, 24, false),
    ('Tennis', 'Novak Djokovic', 'Wimbledon', 2023, 5, 20, 0, true),
    ('Tennis', 'Rafael Nadal', 'Roland Garros', 2023, 4, 18, 1, false),
    ('Futbol', 'Manchester United', 'Premier League', 2023, 70, 80, 15, true),
    ('Futbol', 'Chelsea', 'Premier League', 2023, 65, 75, 18, false);

/* =========================================================================
   DQL - Ma'lumotlarni o'qish va tahlil qilish
   ========================================================================= */

-- 4.1 Barcha jamoa va sportchilarni chiqarish
SELECT * 
FROM musobaqalar;

-- 4.2 Faqat sport_turi va jamoa_nomi/sportchi nomini chiqarish
SELECT sport_turi, jamoa_nomi 
FROM musobaqalar;

-- 4.3 Ochkosi 70 dan yuqori bo'lganlarni chiqarish
SELECT * 
FROM musobaqalar 
WHERE ochkolari > 70;

-- 4.4 Gol soni 80 dan kam bo'lganlarni topish
SELECT * 
FROM musobaqalar 
WHERE gol_soni < 80;

-- 4.5 Uy ziyorati true bo'lganlarni chiqarish
SELECT * 
FROM musobaqalar 
WHERE uy_ziyorati = TRUE;

-- 4.6 Sport turi 'Futbol' bo'lganlarni chiqarish
SELECT * 
FROM musobaqalar 
WHERE sport_turi = 'Futbol';

-- 4.7 Jamoa nomi/ismi 'M' harfi bilan boshlanadiganlarni topish
SELECT * 
FROM musobaqalar 
WHERE jamoa_nomi LIKE 'M%';

-- 4.8 Ochkolar bo'yicha kamayish tartibida saralash
SELECT * 
FROM musobaqalar 
ORDER BY ochkolari DESC;

-- 4.9 Yili bo'yicha o'sish tartibida saralash
SELECT * 
FROM musobaqalar 
ORDER BY yili ASC;

-- 4.10 Eng yuqori ochkoga ega 3 ta jamoa/sportchini chiqarish
SELECT * 
FROM musobaqalar 
ORDER BY ochkolari DESC 
LIMIT 3;

-- 4.11 Limit va offset ishlatib, 2 ta jamoani tashlab keyingi 3 tasini chiqarish
SELECT * 
FROM musobaqalar 
LIMIT 3 OFFSET 2;

-- 4.12 Jami musobaqalar sonini hisoblash
SELECT COUNT(*) AS jami_musobaqalar 
FROM musobaqalar;

-- 4.13 O'rtacha gol soni va ochkolarni hisoblash
SELECT AVG(gol_soni) AS avg_gol_soni, 
       AVG(ochkolari) AS avg_ochkolar 
FROM musobaqalar;

-- 4.14 Eng kam va eng ko'p gol soni bo'lganlarni topish
SELECT MIN(gol_soni) AS eng_kam_gol, 
       MAX(gol_soni) AS eng_kop_gol 
FROM musobaqalar;

-- 4.15 Jami ochkolar summasini hisoblash
SELECT SUM(ochkolari) AS umumiy_ochkolar 
FROM musobaqalar;

-- 4.16 Har bir sport turi bo'yicha musobaqalar sonini chiqarish
SELECT sport_turi, COUNT(*) AS musobaqalar_soni 
FROM musobaqalar 
GROUP BY sport_turi;

-- 4.17 Har bir chempionat bo'yicha o'rtacha ochkolarni hisoblash
SELECT chempionat, AVG(ochkolari) AS ortacha_ochko 
FROM musobaqalar 
GROUP BY chempionat;

-- 4.18 Faqat ochkosi 60 dan yuqori bo'lgan sport turlarni chiqarish (SUM asosida)
SELECT sport_turi, SUM(ochkolari) AS jami_ochko 
FROM musobaqalar 
GROUP BY sport_turi 
HAVING SUM(ochkolari) > 60;

-- 4.19 1 tadan kam musobaqa bo'lgan chempionatlarni chiqarish
SELECT chempionat, COUNT(*) AS musobaqalar_soni 
FROM musobaqalar 
GROUP BY chempionat 
HAVING COUNT(*) < 1;

/* =========================================================================
   DML & DDL - O'zgartirish, o'chirish va jadval strukturasini yangilash
   ========================================================================= */

-- 4.20 Uy ziyorati false bo'lganlarni true qilib yangilash
UPDATE musobaqalar 
SET uy_ziyorati = TRUE 
WHERE uy_ziyorati = FALSE;

-- 4.21 Ochkosi 65 dan kam bo'lganlarni 70 ga oshirish
UPDATE musobaqalar 
SET ochkolari = 70 
WHERE ochkolari < 65;

-- 4.22 Gol soni 20 dan kam bo'lganlarni o'chirish
DELETE FROM musobaqalar 
WHERE gol_soni < 20;

-- 4.23 Yangi ustun qo'shish: murabbiy (varchar)
ALTER TABLE musobaqalar 
ADD COLUMN murabbiy VARCHAR(30);

-- 4.24 Barcha jamoalar va sportchilar uchun murabbiyni 'nomalum' qilib yangilash
UPDATE musobaqalar 
SET murabbiy = 'nomalum';

-- 4.25 Gol soni 90 dan yuqori bo'lganlarni "top scorer" deb nomlash
SELECT jamoa_nomi AS "top scorer", 
       gol_soni 
FROM musobaqalar 
WHERE gol_soni > 90;