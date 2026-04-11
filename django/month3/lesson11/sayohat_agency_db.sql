-- 1.1
CREATE DATABASE sayohat_agency_db;

-- 1.2
\c sayohat_agency_db;

-- 2
CREATE TABLE paketlar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(50) NOT NULL,
    manzil VARCHAR(100) NOT NULL,
    narx DECIMAL(10,2) CHECK (narx > 0),
    davomiylik_kun INT CHECK (davomiylik_kun > 0),
    mavjud_soni INT DEFAULT 0 CHECK (mavjud_soni >= 0)
);

-- 3
CREATE TABLE mijozlar (
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50) NOT NULL,
    yosh INT CHECK (yosh > 0),
    azolik_sana DATE,
    holat VARCHAR(20) DEFAULT 'Faol'
);

-- 4
CREATE TABLE bronlar (
    id SERIAL PRIMARY KEY,
    paket_id INT,
    mijoz_id INT,
    bron_sana DATE,
    holat VARCHAR(20) DEFAULT 'Tasdiqlangan'
);

-- 5.1
ALTER TABLE bronlar
ADD CONSTRAINT fk_bronlar_paket_id
FOREIGN KEY (paket_id)
REFERENCES paketlar(id);

-- 5.2
ALTER TABLE bronlar
ADD CONSTRAINT fk_bronlar_mijoz_id
FOREIGN KEY (mijoz_id)
REFERENCES mijozlar(id);

-- 6.1
INSERT INTO paketlar (nomi, manzil, narx, davomiylik_kun, mavjud_soni)
VALUES
    ('Toshkent-Turkiya', 'Istanbul', 3000000, 7, 10),
    ('Toshkent-Dubay', 'Dubay', 5000000, 5, 5),
    ('Toshkent-Bali', 'Bali', 8000000, 10, 2);

-- 6.2
INSERT INTO mijozlar (ism, yosh, azolik_sana, holat)
VALUES
    ('Ali', 25, '2024-01-01', 'Faol'),
    ('Vali', 30, '2024-02-15', 'Faol'),
    ('Madina', 28, '2024-03-20', 'Faol');

-- 6.3
INSERT INTO bronlar (paket_id, mijoz_id, bron_sana, holat)
VALUES
    (1, 1, '2024-10-01', 'Tasdiqlangan'),
    (2, 2, '2024-10-03', 'Tasdiqlangan'),
    (3, 3, '2024-10-05', 'Bekor qilingan');

-- 7
SELECT
    p.nomi AS "Paket",
    m.ism AS "Mijoz",
    b.bron_sana AS "Bron sana",
    b.holat AS "Bron holati"
FROM paketlar p
INNER JOIN bronlar b
    ON p.id = b.paket_id
INNER JOIN mijozlar m
    ON m.id = b.mijoz_id
WHERE b.holat = 'Tasdiqlangan';

-- 8
SELECT *
FROM paketlar
WHERE mavjud_soni < 5
ORDER BY narx DESC;

-- 9
SELECT
    p.nomi AS "Paket",
    COUNT(b.id) AS "Bron qilgan mijozlar soni"
FROM paketlar p
INNER JOIN bronlar b
    ON p.id = b.paket_id
INNER JOIN mijozlar m
    ON m.id = b.mijoz_id
WHERE b.holat = 'Tasdiqlangan'
GROUP BY p.nomi
HAVING COUNT(b.id) > 1;

-- 10.1
DELETE FROM bronlar
WHERE holat = 'Bekor qilingan';

-- 10.2
SELECT
    p.nomi AS "Paket",
    SUM(p.narx) AS "Jami daromad"
FROM paketlar p
INNER JOIN bronlar b
    ON p.id = b.paket_id
WHERE b.holat = 'Tasdiqlangan'
GROUP BY p.nomi;
