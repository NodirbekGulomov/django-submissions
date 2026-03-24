--4 tekshirish
SELECT *
FROM kitoblar
WHERE isbn = 'ISBN006';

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

--33.1
SELECT nomi, nashr_yili + 1
FROM kitoblar;

--44
SELECT nomi, sahifa_soni,
       CASE
           WHEN sahifa_soni > 400 THEN 'Qalin kitob'
           ELSE 'Ortacha kitob'
           END AS kitob_turi
FROM kitoblar
WHERE sahifa_soni > 300;
