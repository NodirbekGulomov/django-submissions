--1.1
CREATE DATABASE maktab_db;
--1.2
CREATE TABLE sinflar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(20),
    yoshi INT
);
--1.3
CREATE TABLE oquvchilar (
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50),
    familiya VARCHAR(50),
    sinf_id INT REFERENCES sinflar(id)
);
--2
INSERT INTO sinflar (nomi, yoshi)
VALUES ('5-A', 10),
    ('5-B', 10),
    ('6-A', 11);
--3
INSERT INTO oquvchilar (ism, familiya, sinf_id)
VALUES ('Ali', 'Valiyev', 1),
    ('Nodir', 'Karimov', 2),
    ('Gulnoza', 'Rasulova', 1),
    ('Oybek', 'Sultonov', 3),
    ('Shahnoza', 'Ahmedova', 2);
--4
SELECT o.ism AS "O'quvchi ismi", o.familiya AS "O'quvchi familiyasi", s.nomi AS "O'quvchi sinfi", s.yoshi AS "O'quvchi yoshi" FROM oquvchilar o JOIN sinflar s ON o.sinf_id = s.id;
--5
SELECT o.ism AS "O'quvchi ismi", o.familiya AS "O'quvchi familiyasi", s.nomi AS "O'quvchi sinfi", s.yoshi AS "O'quvchi yoshi" FROM oquvchilar o JOIN sinflar s ON o.sinf_id = s.id WHERE s.nomi = '5-A';
--6
SELECT s.nomi AS "Sinf", COUNT(o.*) AS "O'quvchilar soni" FROM sinflar s LEFT JOIN oquvchilar o ON s.id = o.sinf_id GROUP BY s.nomi;
--7
SELECT * FROM oquvchilar o JOIN sinflar s ON o.sinf_id = s.id;
--8
SELECT s.nomi AS "Sinf", COUNT(o.*) AS "O'quvchilar soni" FROM sinflar s LEFT JOIN oquvchilar o ON s.id = o.sinf_id GROUP BY s.nomi HAVING s.nomi ='6-A';
--9
SELECT 