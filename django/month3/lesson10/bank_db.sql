-- 1
CREATE DATABASE bank_db;
-- 2
CREATE TABLE hisoblar (id SERIAL PRIMARY KEY, ism VARCHAR(50), balans DECIMAL
);
-- 3
INSERT INTO hisoblar (ism, balans)
VALUES ('Ali', 1000), ('Vali', 1500), ('Gulnoza', 2000);
DROP TABLE hisoblar;
-- 4
BEGIN;
UPDATE hisoblar SET balans = balans - 200 WHERE ism = 'Ali';
UPDATE hisoblar SET balans = balans + 200 WHERE ism = 'Vali';
COMMIT;
SELECT * FROM hisoblar;
-- 5
BEGIN;
UPDATE hisoblar SET balans = balans - 500 WHERE ism = 'Ali';
UPDATE hisoblar SET balans = balans + 500 WHERE ism = 'Gulnoza';
ROLLBACK;
-- 6
BEGIN;
INSERT INTO hisoblar(ism, balans) VALUES ('Max', 415);
INSERT INTO hisoblar(id, ism , balans) VALUES (1, 'Nik', 14257);
ROLLBACK;
-- 7
BEGIN;
UPDATE hisoblar SET balans = balans - 100 WHERE ism = 'Ali';
UPDATE hisoblar SET balans = balans + 100 WHERE ism = 'Vali';
SAVEPOINT sp;
UPDATE hisoblar SET balans = balans - 50 WHERE ism = 'Ali';
UPDATE hisoblar SET balans = balans + 50 WHERE ism = 'Gulnoza';
ROLLBACK TO SAVEPOINT sp;
COMMIT;