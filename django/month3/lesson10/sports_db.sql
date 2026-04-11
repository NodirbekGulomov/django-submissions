-- 1
CREATE DATABASE kutubxona_db;

\c kutubxona_db

-- 2
CREATE TABLE kitoblar (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    muallif VARCHAR(100) NOT NULL,
    janr VARCHAR(50),
    narx DECIMAL(10, 2) CHECK (narx > 0),
    soni INT DEFAULT 0 CHECK (soni >= 0),
    chop_sana DATE,
    til VARCHAR(30) DEFAULT 'O‘zbek',
    nashriyot_id INT,
    yaratilgan_vaqt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3
CREATE TABLE nashriyotlar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(100) UNIQUE NOT NULL,
    shahar VARCHAR(50)
);

-- 4
ALTER TABLE kitoblar
ADD CONSTRAINT fk_nashriyotlar FOREIGN KEY (nashriyot_id) REFERENCES nashriyotlar(id);

-- 5
INSERT INTO nashriyotlar (nomi, shahar)
VALUES
    ('Yangi Asr', 'Toshkent'),
    ('Bilim', 'Samarqand'),
    ('Ilm Ziyo', 'Buxoro');

-- 6
INSERT INTO kitoblar (nom, muallif, janr, narx, soni, chop_sana, til, nashriyot_id)
VALUES
    ('SQL Asoslari', 'Ali Valiyev', 'Ta''lim', 120000, 10, '2023-01-10', 'O‘zbek', 1),
    ('Python Boshlanish', 'Gulnoza Karimova', 'Ta''lim', 150000, 5, '2022-05-15', 'O‘zbek', 2),
    ('Matematika 101', 'Jasur Ergashev', 'Fan', 90000, 8, '2021-09-01', 'O‘zbek', 1),
    ('Ingliz Tili', 'Malika Tursunova', 'Til', 110000, 12, '2020-02-20', 'Ingliz', 3),
    ('Java Darslari', 'Sardor Qodirov', 'Ta''lim', 170000, 4, '2024-03-11', 'O‘zbek', 2);

-- 7
SELECT *
FROM kitoblar;

-- 8
SELECT
    nom,
    narx
FROM kitoblar;

-- 9
SELECT *
FROM kitoblar
WHERE narx > 100000;

-- 10
SELECT *
FROM kitoblar
WHERE soni < 5;

-- 11
SELECT *
FROM kitoblar
WHERE janr = 'Ta''lim';

-- 12
SELECT *
FROM kitoblar
WHERE nom LIKE '%SQL%';

-- 13
SELECT *
FROM kitoblar
WHERE muallif LIKE 'Ali%';

-- 14
SELECT *
FROM kitoblar
WHERE EXTRACT(YEAR FROM chop_sana) > 2022;

-- 15
SELECT *
FROM kitoblar
ORDER BY narx ASC;

-- 16
SELECT *
FROM kitoblar
ORDER BY chop_sana DESC;

-- 17
SELECT *
FROM kitoblar
ORDER BY narx DESC
LIMIT 3;

-- 18
SELECT *
FROM kitoblar
LIMIT 2 OFFSET 2;

-- 19
UPDATE kitoblar
SET narx = 130000
WHERE narx = 120000;

-- 20
UPDATE kitoblar
SET soni = 3
WHERE soni = 0;

-- 21
DELETE FROM kitoblar
WHERE til = 'Ingliz';

-- 22
SELECT COUNT(*) AS "Kitoblar soni"
FROM kitoblar;

-- 23
SELECT AVG(narx) AS "Kitoblarning o'rtacha narxi"
FROM kitoblar;

-- 24
SELECT
    MIN(narx) AS "Eng arzon narx",
    MAX(narx) AS "Eng qimmat narx"
FROM kitoblar;

-- 25
SELECT SUM(soni) AS "Kitoblarning jami nusxa soni"
FROM kitoblar;

-- 26
SELECT
    janr AS "Janr nomi",
    COUNT(id) AS "Kitoblar soni"
FROM kitoblar
GROUP BY janr;

-- 27
SELECT
    janr AS "Janr nomi",
    COUNT(id) AS "Kitoblar soni"
FROM kitoblar
GROUP BY janr
HAVING COUNT(id) > 1;

-- 28
SELECT
    k.nom AS "Kitob nomi",
    k.muallif AS "Kitob muallifi",
    n.nomi AS "Nashriyot nomi"
FROM kitoblar k
INNER JOIN nashriyotlar n ON k.nashriyot_id = n.id;

-- 29
SELECT
    n.nomi AS "Nashriyot nomi",
    COUNT(k.id) AS "Chiqarilgan kitoblar soni"
FROM nashriyotlar n
INNER JOIN kitoblar k ON n.id = k.nashriyot_id
GROUP BY n.nomi;

-- 30
SELECT
    nom AS "Kitob nomi",
    EXTRACT(YEAR FROM chop_sana) AS "Chiqarilgan yili"
FROM kitoblar;

-- 31
SELECT
    nom AS "Kitob nomi",
    AGE(CURRENT_DATE, chop_sana) AS "Kitob yoshi"
FROM kitoblar;

-- 32
SELECT *
FROM kitoblar
WHERE AGE(CURRENT_DATE, chop_sana) <= INTERVAL '3 years';

-- 33
INSERT INTO kitoblar (nom, muallif, janr, narx, soni, chop_sana, nashriyot_id)
VALUES ('C++', 'Aziz', 'Ta''lim', 200000, 63, '2024-04-08', 2);

SELECT *
FROM kitoblar;

-- 34
INSERT INTO kitoblar (nom, muallif, janr, narx, soni, chop_sana, nashriyot_id)
VALUES ('C#', 'Aziza', 'Ta''lim', -200000, 63, '2024-04-08', 2);

-- 35
INSERT INTO kitoblar (nom, muallif, janr, narx, soni, chop_sana, nashriyot_id)
VALUES ('C#', 'Aziza', 'Ta''lim', 120000, 63, '2024-04-08', 30);

-- 36
SELECT *
FROM kitoblar
ORDER BY nom ASC
LIMIT 4;

-- 37
SELECT
    n.nomi AS "Nashriyot nomi",
    AVG(k.narx) AS "Kitoblarning o'rtacha narxi"
FROM kitoblar k
INNER JOIN nashriyotlar n ON k.nashriyot_id = n.id
GROUP BY n.nomi;

-- 38
SELECT *
FROM kitoblar
WHERE janr = 'Ta''lim' AND narx > (SELECT AVG(narx) FROM kitoblar);

-- 39
SELECT COUNT(id) AS "2023-yilda chop etilgan kitoblarning soni"
FROM kitoblar
WHERE EXTRACT(YEAR FROM chop_sana) = 2023;