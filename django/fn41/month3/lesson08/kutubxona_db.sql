--1
CREATE DATABASE kutubxona_db;
--2
CREATE TABLE kitob(
    kitob_id INT PRIMARY KEY,
    nomi VARCHAR(100),
    nashr_yili INT,
    janr VARCHAR(50),
    sahifalar_soni INT
);
--3
CREATE TABLE muallif(
    muallif_id INT PRIMARY KEY,
    ism VARCHAR(50),
    familiya VARCHAR(50),
    tugilgan_yil INT,
    mamlakat VARCHAR(50)
);
--4
CREATE TABLE kitob_muallif(
    kitob_id INT REFERENCES kitob(kitob_id),
    muallif_id INT REFERENCES muallif(muallif_id)
);
--5
INSERT INTO kitob(kitob_id, nomi, nashr_yili, janr, sahifalar_soni)
VALUES (
        1,
        'Dasturlash Asoslari',
        2020,
        'Texnologiya',
        350
    ),
    (
        2,
        'Ma’lumotlar Bazalari',
        2021,
        'Texnologiya',
        280
    ),
    (3, 'Web Dasturlash', 2019, 'Texnologiya', 420),
    (
        4,
        'Python Avtomatlashtirish',
        2022,
        'Texnologiya',
        300
    ),
    (5, 'Ona Tili Qoidalari', 2018, 'Adabiyot', 200);
--6
INSERT INTO muallif(
        muallif_id,
        ism,
        familiya,
        tugilgan_yil,
        mamlakat
    )
VALUES (1, 'Ali', 'Karimov', 1985, 'O‘zbekiston'),
    (
        2,
        'Nilufar',
        'Toshpulatova',
        1990,
        'O‘zbekiston'
    ),
    (3, 'Sardor', 'Jalolov', 1982, 'O‘zbekiston'),
    (4, 'Shahlo', 'Xolmatova', 1975, 'O‘zbekiston');
--7
INSERT INTO kitob_muallif(kitob_id, muallif_id)
VALUES (1, 1),
    (2, 1),
    (2, 2),
    (3, 3),
    (4, 2),
    (5, 4);
--8.a
SELECT k.*, m.*
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id;
--8.b - xato (DISTINCT ishlatilmagani uchun, ko'p muallifli kitoblar ro'yxatda takrorlanib chiqadi)
SELECT DISTINCT k.*
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id;
--8.c
SELECT k.nomi AS "Kitob nomi"
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id
WHERE m.ism = 'Ali'
    AND m.familiya = 'Karimov';
--8.d - xato (GROUP BY da Select dagi agregat bo'lmagan ustunlar, ya'ni m.ism va m.familiya qatnashishi kerak)
SELECT m.ism AS "Muallif ismi",
    m.familiya AS "Muallif familiyasi",
    COUNT(*) AS "Kitoblar soni"
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id
GROUP BY m.muallif_id, m.ism, m.familiya;
--8.e
SELECT k.*, m.*
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id
WHERE k.nashr_yili > 2020;
--8.f
SELECT k.*, m.*
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id
ORDER BY k.sahifalar_soni DESC;
--8.g - xato (GROUP BY da Select dagi barcha oddiy ustunlar qo'shilishi kerak)
SELECT m.ism AS "Muallif ismi",
    m.familiya AS "Muallif familiyasi",
    m.tugilgan_yil AS "Muallif tugilgan yili",
    COUNT(*) AS "Kitoblar soni"
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id
GROUP BY m.muallif_id, m.ism, m.familiya, m.tugilgan_yil;
--8.h
SELECT k.*, m.*
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id
WHERE k.janr = 'Texnologiya';
--8.i - xato (GROUP BY ro'yxatida k.nomi ham bo'lishi standart bo'yicha talab qilinadi)
SELECT k.nomi AS "Kitob nomi",
    STRING_AGG(m.ism || ' ' || m.familiya, ', ' ORDER BY m.ism) AS "Mualliflar"
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id
GROUP BY k.kitob_id, k.nomi;
--8.j - xato (GROUP BY k.kitob_id ishlatilganda m.ism va m.familiyani Select qilib bo'lmaydi. Subquery ishlatish qulayroq va to'g'ri)
SELECT k.nomi AS "Kitob nomi",
    m.ism AS "Muallif ismi",
    m.familiya AS "Muallif familiyasi"
FROM kitob k
    JOIN kitob_muallif km ON k.kitob_id = km.kitob_id
    JOIN muallif m ON m.muallif_id = km.muallif_id
WHERE k.kitob_id IN (
    SELECT kitob_id
    FROM kitob_muallif
    GROUP BY kitob_id
    HAVING COUNT(muallif_id) = 1
);