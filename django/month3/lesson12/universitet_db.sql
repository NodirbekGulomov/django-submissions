\! cls

-- 1.1
CREATE DATABASE universitet_db;

-- 1.2
\c universitet_db;

-- 2
CREATE TABLE fakultetlar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(50) UNIQUE NOT NULL
);

-- 3
CREATE TABLE talabalar (
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50) NOT NULL,
    yosh INT CHECK (yosh > 0),
    kontrakt DECIMAL(10,2) CHECK (kontrakt > 0),
    qabul_sana DATE,
    fakultet_id INT,
    holat VARCHAR(20) DEFAULT 'Faol'
);

-- 4.1
ALTER TABLE talabalar
ADD CONSTRAINT fk_talabalar_fakultet_id
FOREIGN KEY (fakultet_id)
REFERENCES fakultetlar(id);

-- 4.2
INSERT INTO fakultetlar (nomi)
VALUES
    ('Dasturlash'),
    ('Iqtisod'),
    ('Matematika');

-- 4.3
INSERT INTO talabalar (ism, yosh, kontrakt, qabul_sana, fakultet_id, holat)
VALUES
    ('Ali', 20, 12000000, '2024-09-01', 1, 'Faol'),
    ('Vali', 22, 10000000, '2024-09-03', 2, 'Faol'),
    ('Gul', 19, 9000000, '2024-09-05', 1, 'Faol'),
    ('Sardor', 21, 11000000, '2024-09-07', 3, 'Akadem'),
    ('Madina', 20, 13000000, '2024-09-10', 2, 'Faol');

-- 5
SELECT
    ism AS "Talaba ismi",
    kontrakt AS "Kontrakt summasi"
FROM talabalar
WHERE kontrakt > 10000000
ORDER BY kontrakt DESC; 

-- 6
SELECT *
FROM talabalar
WHERE ism LIKE('A%') OR yosh = 20;

--7
SELECT
    f.nomi AS "Fakultet",
    COUNT(t.id) AS "Talabalar soni"
FROM fakultetlar f
INNER JOIN talabalar t
    ON f.id = t.fakultet_id
GROUP BY f.nomi
HAVING COUNT(t.id) > 1;

-- 8
SELECT
    t.ism AS "Talaba",
    f.nomi AS "Fakultet",
    t.qabul_sana AS "Qabul sanasi"
FROM talabalar t
INNER JOIN fakultetlar f
    ON t.fakultet_id = f.id;

-- 9.1
SELECT *
FROM talabalar
ORDER BY qabul_sana DESC
LIMIT 3;

-- 9.2
SELECT *
FROM talabalar
ORDER BY qabul_sana DESC
LIMIT 2
OFFSET 1;

-- 10.1
DELETE FROM talabalar
WHERE holat = 'Akadem';

-- 10.2
SELECT AVG(kontrakt) AS "O‘rtacha kontrakt summasi"
FROM talabalar;

\c postgres;
DROP DATABASE universitet_db;
