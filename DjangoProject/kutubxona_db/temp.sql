--1
CREATE DATABASE kutubxona;


--2
CREATE TABLE kitoblar
(
    id          SERIAL PRIMARY KEY,
    nomi        VARCHAR(100) NOT NULL,
    muallif     VARCHAR(100) NOT NULL,
    narx        NUMERIC(8, 2) CHECK ( narx > 0 ),
    sahifa_soni INTEGER CHECK ( sahifa_soni > 0 ),
    til         VARCHAR(30) DEFAULT 'uzbek',
    isbn        VARCHAR(20) UNIQUE,
    nashr_yili  INTEGER CHECK ( nashr_yili > 1900 ),
    mavjud      BOOLEAN     DEFAULT TRUE
);


--3
INSERT INTO kitoblar(nomi, muallif, narx, sahifa_soni, til, isbn, nashr_yili)
VALUES ('O‘tkan kunlar', 'Abdulla Qodiriy', 45000, 320, 'uzbek', 'ISBN001', 1926),
       ('Atomic Habits', 'James Clear', 120000, 280, 'english', 'ISBN002', 2018),
       ('Clean Code', 'Robert Martin', 150000, 450, 'english', 'ISBN003', 2008),
       ('Alchemist', 'Paulo Coelho', 90000, 200, 'english', 'ISBN004', 1988),
       ('Python Crash Course', 'Eric Matthes', 180000, 500, 'english', 'ISBN005', 2019);


--4
INSERT INTO kitoblar(nomi, muallif, narx, sahifa_soni, isbn, nashr_yili)
VALUES ('Kitob', 'Muallif', 60000, 80, 'ISBN006', 1988);

--4 tekshirish
SELECT *
FROM kitoblar
WHERE isbn = 'ISBN006';


--5
INSERT INTO kitoblar(nomi, muallif, narx, sahifa_soni, isbn, nashr_yili)
VALUES ('Ertak 2', 'Ertakchi', 0, 72, 'ISBN007', 1999);


--6
INSERT INTO kitoblar(nomi, muallif, narx, sahifa_soni, isbn, nashr_yili)
VALUES ('Ertak 2', 'Ertakchi', 120000, 112, 'ISBN007', 2008),
       ('Ertak 3', 'Ertakchi', 120000, 112, 'ISBN007', 2008);


--7
INSERT INTO kitoblar(nomi, muallif, narx, sahifa_soni, isbn, nashr_yili)
VALUES (NULL, 'Xalq', 1, 1, 'ISBN007', 1999);


--8
SELECT *
FROM kitoblar;


--9
SELECT nomi, narx
FROM kitoblar;


--10
SELECT *
FROM kitoblar
WHERE narx > 100000;


--11
SELECT *
FROM kitoblar
WHERE sahifa_soni < 300;


--12
SELECT *
FROM kitoblar
WHERE til = 'english';


--13
SELECT *
FROM kitoblar
WHERE mavjud = TRUE;


--14
SELECT *
FROM kitoblar
WHERE narx > 100000
  AND sahifa_soni > 300;


--15
UPDATE kitoblar
SET narx=130000
WHERE nomi = 'Atomic Habits';


--16
UPDATE kitoblar
SET mavjud = FALSE;


--17
DELETE
FROM kitoblar
WHERE nashr_yili < 2010;


--18
SELECT *
FROM kitoblar
WHERE nomi LIKE '%Code%';


--19
SELECT *
FROM kitoblar
ORDER BY narx;


--20
SELECT *
FROM kitoblar
ORDER BY narx DESC;


--21
SELECT *
FROM kitoblar
ORDER BY narx DESC
LIMIT 3;


--22
SELECT *
FROM kitoblar
ORDER BY narx
LIMIT 2;


--23
SELECT *
FROM kitoblar
WHERE narx BETWEEN 80000 AND 150000;


--24
UPDATE kitoblar
SET mavjud = TRUE
WHERE mavjud = FALSE;


--25
UPDATE kitoblar
SET narx = narx * 1.1
WHERE til = 'uzbek';


--26
UPDATE kitoblar
SET mavjud = FALSE
WHERE nashr_yili < 2000;


--27
UPDATE kitoblar
SET narx = narx * 0.8
WHERE nomi LIKE '%Python%';


--28
UPDATE kitoblar
SET narx = narx + 5000
WHERE sahifa_soni > 400;


--29
UPDATE kitoblar
SET nomi = 'Yangi kitob',
    narx = 100000
WHERE id = 1;


--30
UPDATE kitoblar
SET muallif = 'Yangi muallif'
WHERE isbn = 'ISBN003';


--31
UPDATE kitoblar
SET mavjud = FALSE
WHERE til = 'english'
  AND narx > 100000;


--32
UPDATE kitoblar
SET narx = narx * 2
WHERE sahifa_soni < 200;


--33.1
SELECT nomi, nashr_yili + 1
FROM kitoblar;


--33.2
UPDATE kitoblar
SET nashr_yili = nashr_yili + 1;

--36
DELETE
FROM kitoblar
WHERE mavjud = FALSE;


--37
DELETE
FROM kitoblar
WHERE narx < 50000;


--38
DELETE
FROM kitoblar
WHERE til = 'english';


--39
DELETE
FROM kitoblar
WHERE nomi LIKE '%Alchemist%';


--40
DELETE
FROM kitoblar
WHERE sahifa_soni < 100;


--41
DELETE
FROM kitoblar
WHERE id = 1;


--42
DELETE
FROM kitoblar
WHERE nashr_yili > 2015;


--43
UPDATE kitoblar
SET mavjud = CASE
                 WHEN til = 'uzbek' THEN TRUE
                 ELSE FALSE
    END;


--44
SELECT nomi, sahifa_soni,
       CASE
           WHEN sahifa_soni > 400 THEN 'Qalin kitob'
           ELSE 'Ortacha kitob'
           END AS kitob_turi
FROM kitoblar
WHERE sahifa_soni > 300;

--45
DELETE
FROM kitoblar
WHERE isbn = 'ISBN001';
