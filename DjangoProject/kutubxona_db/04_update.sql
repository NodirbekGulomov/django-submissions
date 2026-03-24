--15
UPDATE kitoblar
SET narx=130000
WHERE nomi = 'Atomic Habits';

--16
UPDATE kitoblar
SET mavjud = FALSE;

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

--33.2
UPDATE kitoblar
SET nashr_yili = nashr_yili + 1;

--43
UPDATE kitoblar
SET mavjud = CASE
                 WHEN til = 'uzbek' THEN TRUE
                 ELSE FALSE
    END;
