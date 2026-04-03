--1
CREATE DATABASE shifoxona_db;
CREATE TABLE bemorlar(
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50),
    familiya VARCHAR(50),
    yosh INT
);
CREATE TABLE shifokorlar(
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50),
    familiya VARCHAR(50),
    mutaxassislik VARCHAR(50)
);
CREATE TABLE qabul(
    id SERIAL PRIMARY KEY,
    bemor_id INT REFERENCES bemorlar(id),
    shifokor_id INT REFERENCES shifokorlar(id),
    sana DATE
);
--2
INSERT INTO bemorlar (ism, familiya, yosh)
VALUES ('Ali', 'Valiyev', 25),
    ('Gulnoza', 'Rasulova', 30),
    ('Nodir', 'Karimov', 40),
    ('Shahlo', 'Ahmedova', 28);
--3
INSERT INTO shifokorlar (ism, familiya, mutaxassislik)
VALUES ('Rustam', 'Ergashev', 'Terapiya'),
    ('Diyor', 'Abdullayev', 'Stomatologiya'),
    ('Madina', 'Tursunova', 'Kardiologiya');
--4
INSERT INTO qabul (bemor_id, shifokor_id, sana)
VALUES (1, 1, '2026-03-01'),
    (2, 2, '2026-03-02'),
    (3, 3, '2026-03-03'),
    (4, 1, '2026-03-04');
--5
SELECT b.ism AS "Bemor ismi",
    b.familiya AS "Bemor familiyasi",
    s.ism AS "Shifokor ismi",
    s.familiya AS "Shifokor familiyasi"
FROM bemorlar b
    JOIN qabul q ON b.id = q.bemor_id
    JOIN shifokorlar s ON q.shifokor_id = s.id;
--6
SELECT *
FROM shifokorlar s
    LEFT JOIN qabul q ON s.id = q.shifokor_id;
--7
SELECT b.ism AS "Bemor ismi",
    b.familiya AS "Bemor familiyasi",
    s.ism AS "Shifokor ismi",
    s.familiya AS "Shifokor familiyasi"
FROM bemorlar b
    JOIN qabul q ON b.id = q.bemor_id
    JOIN shifokorlar s ON q.shifokor_id = s.id;
--8
SELECT b.ism AS "Bemor ismi",
    b.familiya AS "Bemor familiyasi",
    s.ism AS "Shifokor ismi",
    s.familiya AS "Shifokor familiyasi"
FROM bemorlar b
    JOIN qabul q ON b.id = q.bemor_id
    JOIN shifokorlar s ON q.shifokor_id = s.id WHERE q.sana = '2026-03-02';