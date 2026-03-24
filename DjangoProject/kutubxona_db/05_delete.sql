--17
DELETE
FROM kitoblar
WHERE nashr_yili < 2010;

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

--45
DELETE
FROM kitoblar
WHERE isbn = 'ISBN001';
