--1
CREATE DATABASE kurs_jadval_db;
--2
CREATE TABLE dars_jadvali (
    dars_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    kurs_nomi VARCHAR(100),
    ustoz_ismi VARCHAR(50),
    dars_sanasi DATE,
    boshlanish_vaqti TIME,
    davomiyligi INTERVAL,
    yaratilgan_vaqt TIMESTAMP DEFAULT NOW()
);
--3
INSERT INTO dars_jadvali (dars_id, kurs_nomi, ustoz_ismi, dars_sanasi, boshlanish_vaqti, davomiyligi, yaratilgan_vaqt)
VALUES
    (gen_random_uuid(), 'Matematika',   'Ali Valiyev',      '2026-04-01', '09:00', INTERVAL '1 hour',            NOW()),
    (gen_random_uuid(), 'Fizika',       'Sardor Karimov',   '2026-04-01', '11:00', INTERVAL '1 hour 30 minutes', NOW()),
    (gen_random_uuid(), 'Ingliz tili',  'Malika Xasanova',  '2026-04-02', '10:00', INTERVAL '45 minutes',        NOW()),
    (gen_random_uuid(), 'Dasturlash',   'Bekzod Tursunov',  '2026-04-02', '14:00', INTERVAL '2 hours',           NOW()),
    (gen_random_uuid(), 'Kimyo',        'Dilshod Rahimov',  '2026-04-03', '09:30', INTERVAL '1 hour',            NOW()),
    (gen_random_uuid(), 'Biologiya',    'Nigora Sobirova',  '2026-04-03', '13:00', INTERVAL '1 hour 30 minutes', NOW()),
    (gen_random_uuid(), 'Tarix',        'Jasur Qodirov',    '2026-04-04', '10:15', INTERVAL '45 minutes',        NOW()),
    (gen_random_uuid(), 'Geografiya',   'Zarina Ismoilova', '2026-04-04', '15:00', INTERVAL '2 hours',           NOW()),
    (gen_random_uuid(), 'Rus tili',     'Otabek Jo‘rayev',  '2026-04-05', '08:45', INTERVAL '1 hour',            NOW()),
    (gen_random_uuid(), 'Python',       'Azizbek Mamatov',  '2026-04-05', '16:00', INTERVAL '1 hour 30 minutes', NOW());
--4
SELECT kurs_nomi AS "Kurs nomi",
       dars_sanasi AS "Dars sanasi"
FROM dars_jadvali;
--5
SELECT * 
FROM dars_jadvali
WHERE dars_sanasi = CURRENT_DATE;
--6
SELECT *
FROM dars_jadvali
WHERE boshlanish_vaqti > '14:00';
--7
SELECT *
FROM dars_jadvali
WHERE davomiyligi > INTERVAL '1 hour';
--8
SELECT kurs_nomi AS "Kurs nomi",
       boshlanish_vaqti AS "Boshlanish vaqti",
       boshlanish_vaqti + davomiyligi AS "Tugash vaqti",
       davomiyligi AS "Davomiyligi"
FROM dars_jadvali;
--9
SELECT kurs_nomi AS "Kurs nomi",
       dars_sanasi + boshlanish_vaqti AS "Dars sanasi"
FROM dars_jadvali;
--10
SELECT *
FROM dars_jadvali
ORDER BY yaratilgan_vaqt DESC
LIMIT 5;
--11
SELECT kurs_nomi AS "Kurs nomi",
       boshlanish_vaqti AS "Boshlanish vaqti",
       boshlanish_vaqti + davomiyligi + INTERVAL '15 minutes' AS "Tugash vaqti",
       davomiyligi + INTERVAL '15 minutes' AS "Davomiyligi"
FROM dars_jadvali;
--12
SELECT *
FROM dars_jadvali
WHERE davomiyligi < INTERVAL '1 hour';
--13
SELECT *
FROM dars_jadvali
WHERE boshlanish_vaqti + davomiyligi < NOW();
--14
SELECT *
FROM dars_jadvali
WHERE boshlanish_vaqti - INTERVAL '30 minutes' < NOW()
  AND NOW() < boshlanish_vaqti;
--15
SELECT dars_sanasi + boshlanish_vaqti - yaratilgan_vaqt AS "Farq",
       yaratilgan_vaqt AS "Yaratilgan vaqt",
       dars_sanasi + boshlanish_vaqti AS "Dars sanasi"
FROM dars_jadvali;
--16
SELECT *
FROM dars_jadvali
WHERE dars_sanasi = CURRENT_DATE + INTERVAL '1 day';
--17
SELECT *
FROM dars_jadvali
WHERE dars_id = '05915dae-2d1c-4551-802a-0a737b6dbcdb';
--18
SELECT kurs_nomi AS "Kurs nomi",
       EXTRACT(DATE FROM yaratilgan_vaqt) AS "Yaratilgan sana"
FROM dars_jadvali;
--19
SELECT kurs_nomi AS "Kurs nomi",
       EXTRACT(HOUR FROM boshlanish_vaqti) AS "Boshlanish soati"
FROM dars_jadvali;