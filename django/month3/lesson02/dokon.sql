-- A
CREATE DATABASE dokon;
\c dokon;
-- B
CREATE TABLE mahsulotlar (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(50) NOT NULL,
    kategoriya VARCHAR(50) NOT NULL,
    narx DECIMAL(10, 2) NOT NULL,
    miqdor INT NOT NULL,
    ishlab_chiqaruvchi VARCHAR(50) NOT NULL
);
-- C
INSERT INTO mahsulotlar (nomi, kategoriya, narx, miqdor, ishlab_chiqaruvchi) VALUES
    ('Laptop', 'Elektronika', 1200, 5, 'Dell'),
    ('Telefon', 'Elektronika', 800, 10, 'Samsung'),
    ('Sichqoncha', 'Aksessuar', 25, 50, 'Logitech'),
    ('Klaviatura', 'Aksessuar', 45, 40, 'Logitech'),
    ('Monitor', 'Elektronika', 300, 12, 'LG'),
    ('Printer', 'Ofis texnikasi', 200, 7, 'Canon'),
    ('Skaner', 'Ofis texnikasi', 180, 6, 'Epson'),
    ('Flashka', 'Aksessuar', 15, 100, 'Kingston'),
    ('Router', 'Tarmoq qurilmasi', 90, 20, 'TP-Link');
-- 1
SELECT * FROM mahsulotlar;
-- 2
SELECT nomi, narx FROM mahsulotlar;
-- 3
SELECT * FROM mahsulotlar WHERE nomi = 'Laptop';
-- 4
SELECT * FROM mahsulotlar WHERE kategoriya = 'Elektronika';
-- 5
SELECT * FROM mahsulotlar WHERE narx = 300;
-- 6
SELECT * FROM mahsulotlar WHERE narx > 300;
-- 7
SELECT * FROM mahsulotlar WHERE narx < 100;
-- 8
SELECT * FROM mahsulotlar WHERE miqdor = 10;
-- 9
SELECT * FROM mahsulotlar WHERE miqdor > 20;
-- 10
SELECT * FROM mahsulotlar WHERE ishlab_chiqaruvchi = 'Logitech';
-- 11
SELECT * FROM mahsulotlar WHERE kategoriya = 'Aksessuar';
-- 12
SELECT * FROM mahsulotlar WHERE kategoriya = 'Elektronika' AND narx > 500;
-- 13
SELECT * FROM mahsulotlar WHERE kategoriya = 'Aksessuar' AND narx > 30;
-- 14
SELECT * FROM mahsulotlar WHERE kategoriya = 'Ofis texnikasi' AND narx > 200;
-- 15
SELECT * FROM mahsulotlar WHERE narx > 100 AND narx < 500;
-- 16
SELECT * FROM mahsulotlar WHERE miqdor > 10 AND narx > 100;
-- 17
SELECT * FROM mahsulotlar WHERE kategoriya = 'Elektronika' OR kategoriya = 'Aksessuar';
-- 18
SELECT * FROM mahsulotlar WHERE ishlab_chiqaruvchi = 'Dell' OR ishlab_chiqaruvchi = 'Samsung';
-- 19
SELECT * FROM mahsulotlar WHERE narx < 50 OR miqdor > 80;
-- 20
SELECT * FROM mahsulotlar WHERE kategoriya != 'Elektronika';
-- 21
SELECT * FROM mahsulotlar WHERE ishlab_chiqaruvchi != 'Logitech';
-- 22
SELECT * FROM mahsulotlar WHERE narx != 200;
-- 23
SELECT * FROM mahsulotlar WHERE narx > 50 AND narx < 300;
-- 24
SELECT * FROM mahsulotlar WHERE kategoriya = 'Aksessuar' AND miqdor > 40;
-- 25
SELECT nomi, narx FROM mahsulotlar WHERE kategoriya != 'Elektronika';
-- 26
SELECT nomi, ishlab_chiqaruvchi FROM mahsulotlar WHERE kategoriya = 'Ofis texnikasi';
-- 27
SELECT nomi FROM mahsulotlar WHERE narx > 200;
-- 28
SELECT * FROM mahsulotlar WHERE ishlab_chiqaruvchi = 'TP-Link' AND narx < 100;
-- 29
SELECT * FROM mahsulotlar WHERE kategoriya = 'Aksessuar' AND narx > 40;
-- 30
SELECT * FROM mahsulotlar WHERE miqdor > 10 AND kategoriya = 'Elektronika';