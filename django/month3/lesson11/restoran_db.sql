-- 1.1
CREATE DATABASE restoran_db;

-- 1.2
\c restoran_db;

-- 2
CREATE TABLE kategoriyalar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(50) UNIQUE NOT NULL
);

-- 3
CREATE TABLE taomlar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(50) NOT NULL,
    narx DECIMAL(10,2) CHECK (narx > 0),
    porsiya_soni INT CHECK (porsiya_soni >= 0),
    tayyorlangan_sana DATE,
    kategoriya_id INT,
    holat VARCHAR(20) DEFAULT 'Mavjud'
);

-- 4.1
ALTER TABLE taomlar
ADD CONSTRAINT fk_taomlar_kategoriya_id
FOREIGN KEY (kategoriya_id)
REFERENCES kategoriyalar(id);

-- 4.2
INSERT INTO kategoriyalar (nomi)
VALUES
    ('Milliy'),
    ('Fast Food'),
    ('Ichimlik');

-- 4.3
INSERT INTO taomlar (nomi, narx, porsiya_soni, tayyorlangan_sana, kategoriya_id, holat)
VALUES
    ('Osh', 35000, 20, '2024-10-01', 1, 'Mavjud'),
    ('Lavash', 28000, 15, '2024-10-02', 2, 'Mavjud'),
    ('Cola', 10000, 30, '2024-10-03', 3, 'Tugagan'),
    ('Somsa', 12000, 25, '2024-10-04', 1, 'Mavjud'),
    ('Burger', 30000, 10, '2024-10-05', 2, 'Mavjud');

-- 5
SELECT
    nomi AS "Taom",
    narx AS "Narx"
FROM taomlar
WHERE narx > 20000
ORDER BY narx DESC;

-- 6
SELECT *
FROM taomlar
WHERE nomi ILIKE ('B%') OR porsiya_soni > 20;

-- 7
SELECT k.nomi AS "Kategoriya",
    COUNT(t.id) AS "Taomlar soni"
FROM kategoriyalar k
INNER JOIN taomlar t
    ON k.id = t.kategoriya_id
GROUP BY k.nomi
HAVING COUNT(t.id) > 1;

-- 8
SELECT
    t.nomi AS "Taom",
    k.nomi AS "Kategoriya",
    t.tayyorlangan_sana AS "Tayyorlangan sana"
FROM taomlar t
INNER JOIN kategoriyalar k
    ON t.kategoriya_id = k.id;

-- 9.1
SELECT *
FROM taomlar
ORDER BY tayyorlangan_sana DESC
LIMIT 3;

-- 9.2
SELECT *
FROM taomlar
ORDER BY tayyorlangan_sana DESC
LIMIT 2
OFFSET 1;

-- 10.1
DELETE FROM taomlar
WHERE holat = 'Tugagan';

-- 10.2
SELECT AVG(narx) AS "Taomlarning o'rtacha narxi"
FROM taomlar;
