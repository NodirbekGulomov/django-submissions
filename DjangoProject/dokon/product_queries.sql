--1
SELECT *
FROM mahsulotlar;


--2
SELECT nomi, narx
FROM mahsulotlar;


--3
SELECT *
FROM mahsulotlar
WHERE nomi = 'Laptop';


--4
SELECT *
FROM mahsulotlar
WHERE kategoriya = 'Elektronika';


--5
SELECT *
FROM mahsulotlar
WHERE narx = 300;


--6
SELECT *
FROM mahsulotlar
WHERE narx > 300;


--7
SELECT *
FROM mahsulotlar
WHERE narx < 100;


--8
SELECT *
FROM mahsulotlar
WHERE miqdor = 10;


--9
SELECT *
FROM mahsulotlar
WHERE miqdor > 20;


--10
SELECT *
FROM mahsulotlar
WHERE ishlab_chiqaruvchi = 'Logitech';


--11
SELECT *
FROM mahsulotlar
WHERE kategoriya = 'Aksessuar';


--12
SELECT *
FROM mahsulotlar
WHERE kategoriya = 'Elektronika'
  AND narx > 500;


--13
SELECT *
FROM mahsulotlar
WHERE kategoriya = 'Aksessuar'
  AND narx > 30;


--14
SELECT *
FROM mahsulotlar
WHERE kategoriya = 'Ofis texnikasi'
  AND narx > 200;


--15
SELECT *
FROM mahsulotlar
WHERE narx > 100
  AND narx < 500;


--16
SELECT *
FROM mahsulotlar
WHERE miqdor > 10
  AND narx > 100;


--17
SELECT *
FROM mahsulotlar
WHERE kategoriya IN ('Elektronika', 'Aksessuar');


--18
SELECT *
FROM mahsulotlar
WHERE ishlab_chiqaruvchi IN ('Dell', 'Samsung');


--19
SELECT *
FROM mahsulotlar
WHERE narx < 50
   OR miqdor > 80;


--20
SELECT *
FROM mahsulotlar
WHERE kategoriya != 'Elektronika';


--21
SELECT *
FROM mahsulotlar
WHERE ishlab_chiqaruvchi != 'Logitech';


--22
SELECT *
FROM mahsulotlar
WHERE narx != 200;


--23
SELECT *
FROM mahsulotlar
WHERE narx > 50
  AND narx < 300;


--24
SELECT *
FROM mahsulotlar
WHERE kategoriya = 'Aksessuar'
  AND miqdor > 40;


--25
SELECT nomi, narx
FROM mahsulotlar
WHERE kategoriya = 'Elektronika';


--26
SELECT nomi, ishlab_chiqaruvchi
FROM mahsulotlar
WHERE kategoriya = 'Ofis texnikasi';


--27
SELECT nomi
FROM mahsulotlar
WHERE narx > 200;


--28
SELECT *
FROM mahsulotlar
WHERE ishlab_chiqaruvchi = 'TP-Link'
  AND narx < 100;


--29
SELECT *
FROM mahsulotlar
WHERE kategoriya = 'Aksessuar'
  AND narx > 40;


--30
SELECT *
FROM mahsulotlar
WHERE miqdor > 10
  AND kategoriya = 'Elektronika';
