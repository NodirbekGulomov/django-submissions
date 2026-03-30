CREATE DATABASE kutubxona_db;
CREATE TABLE kitoblar(
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(100),
    muallif VARCHAR(50),
    yil INT,
    janr VARCHAR(50),
    sahifalar_soni INT,
    narx DECIMAL(7, 2),
    mavjud BOOLEAN
);
INSERT INTO kitoblar(
        nomi,
        muallif,
        yil,
        janr,
        sahifalar_soni,
        narx,
        mavjud
    )
VALUES (
        'Alkimyo',
        'Paulo Koelho',
        1988,
        'Roman',
        208,
        15.50,
        true
    ),
    (
        '1984',
        'Jorj Orvell',
        1949,
        'Distopiya',
        328,
        12.75,
        true
    ),
    (
        'Sherlok Holms',
        'Artur Konan Doyl',
        1892,
        'Detektiv',
        221,
        10.00,
        false
    ),
    (
        'Dunyo Tarixi',
        'Yuval Noah Harari',
        2014,
        'Tarix',
        450,
        20.00,
        true
    ),
    (
        'O‘tgan Kunlar',
        'Sadriddin Ayni',
        1925,
        'Roman',
        320,
        8.50,
        true
    );
--1
ALTER TABLE kitoblar
ADD COLUMN til VARCHAR(20);
--2
ALTER TABLE kitoblar
ALTER COLUMN narx TYPE DECIMAL(8, 2);
--3
ALTER TABLE kitoblar
ALTER COLUMN mavjud
SET NOT NULL;
--4
ALTER TABLE kitoblar DROP COLUMN janr;
--5
ALTER TABLE kitoblar
ALTER COLUMN muallif TYPE VARCHAR(100);
--6
ALTER TABLE kitoblar
ADD COLUMN isbn VARCHAR(20) UNIQUE;
--7
ALTER TABLE kitoblar
ALTER COLUMN sahifalar_soni
SET DEFAULT 100;
--8
ALTER TABLE kitoblar
ADD COLUMN janr_turi VARCHAR(50);
--9
UPDATE kitoblar
SET til = 'O''zbek';
--10
ALTER TABLE kitoblar
ALTER COLUMN familiya
SET NOT NULL;
--11
ALTER TABLE kitoblar
ALTER COLUMN muallif
SET NOT NULL;
--12
ALTER TABLE kitoblar
ADD COLUMN nashr_yili INT DEFAULT 2000;
--13
ALTER TABLE kitoblar DROP COLUMN janr_turi;