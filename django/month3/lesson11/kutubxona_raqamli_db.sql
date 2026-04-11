-- 1.1
CREATE DATABASE kutubxona_raqamli_db;

-- 1.2
\c kutubxona_raqamli_db;

-- 2
CREATE TABLE kitoblar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(100) NOT NULL,
    janr VARCHAR(50),
    narx DECIMAL(10, 2) CHECK (narx > 0),
    nusxa_soni INT DEFAULT 0 CHECK (nusxa_soni >= 0),
    chop_sana DATE,
    holat VARCHAR(20) DEFAULT 'Mavjud'
);

-- 3
CREATE TABLE foydalanuvchilar(
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50) NOT NULL,
    yosh INT CHECK (yosh > 0),
    azolik_sana DATE,
    faollik VARCHAR(20) DEFAULT 'Faol'
);

-- 4
CREATE TABLE qarzlar(
    id SERIAL PRIMARY KEY,
    kitob_id INT,
    foydalanuvchi_id INT,
    qarz_sana DATE,
    qayt_sana DATE,
    holat VARCHAR(20) DEFAULT 'Qaytarilmagan'
);

-- 5.1
ALTER TABLE qarzlar
ADD CONSTRAINT fk_qarzlar_kitob_id
FOREIGN KEY (kitob_id)
REFERENCES kitoblar(id);

-- 5.2
ALTER TABLE qarzlar
ADD CONSTRAINT fk_qarzlar_foydalanuvchi_id
FOREIGN KEY (foydalanuvchi_id)
REFERENCES foydalanuvchilar(id);

-- 6.1
INSERT INTO kitoblar (nomi, janr, narx, nusxa_soni, chop_sana, holat)
VALUES
    ('SQL Asoslari', 'Ta''lim', 120000, 10, '2023-01-10', 'Mavjud'),
    ('Python Boshlanish', 'Ta''lim', 150000, 5, '2022-05-15', 'Mavjud'),
    ('Matematika 101', 'Fan', 90000, 8, '2021-09-01', 'Mavjud'),
    ('Ingliz Tili', 'Til', 110000, 12, '2020-02-20', 'Mavjud');

-- 6.2
INSERT INTO foydalanuvchilar (ism, yosh, azolik_sana, faollik)
VALUES
    ('Ali', 20, '2024-01-01', 'Faol'),
    ('Vali', 22, '2024-02-01', 'Faol'),
    ('Gulnoza', 19, '2024-03-01', 'Faol');

-- 6.3
INSERT INTO qarzlar (kitob_id, foydalanuvchi_id, qarz_sana, qayt_sana, holat)
VALUES
    (1, 1, '2024-10-01', '2024-10-10', 'Qaytarilmagan'),
    (2, 2, '2024-10-03', '2024-10-13', 'Qaytarilgan'),
    (3, 3, '2024-10-05', NULL, 'Qaytarilmagan');

-- 7
SELECT
    k.nomi AS "Kitob",
    f.ism AS "Foydalanuvchi",
    q.qarz_sana AS "Qarz olingan sana",
    q.qayt_sana AS "Qayt qilingan sana"
FROM qarzlar q
INNER JOIN kitoblar k
    ON q.kitob_id = k.id
INNER JOIN foydalanuvchilar f
    ON f.id = q.foydalanuvchi_id;

-- 8
SELECT
    k.nomi AS "Kitob",
    f.ism AS "Foydalanuvchi",
    f.yosh AS "Foydalanuvchining yoshi"
FROM kitoblar k
INNER JOIN qarzlar q
    ON k.id = q.kitob_id
INNER JOIN foydalanuvchilar f
    ON f.id = q.foydalanuvchi_id
WHERE q.holat = 'Qaytarilmagan'
ORDER BY f.yosh DESC;

-- 9
SELECT
    f.ism AS "Foydalanuvchi",
    COUNT(k.id) AS "Jami qarzlangan kitoblar soni"
FROM foydalanuvchilar f
INNER JOIN qarzlar q
    ON f.id = q.foydalanuvchi_id
INNER JOIN kitoblar k
    ON k.id = q.kitob_id
GROUP BY f.ism
HAVING COUNT(k.id) > 1;

-- 10
UPDATE qarzlar
SET holat = 'Kechiktirilgan'
WHERE CURRENT_DATE - qarz_sana > 7 AND holat = 'Qaytarilmagan';
