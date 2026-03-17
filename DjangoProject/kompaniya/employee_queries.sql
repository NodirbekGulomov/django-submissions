-- 4
SELECT *
FROM ishchilar;


-- 5
SELECT ismi, lavozim
FROM ishchilar;


-- 6
SELECT *
FROM ishchilar
WHERE ismi = 'Ali';


-- 7
SELECT *
FROM ishchilar
WHERE lavozim = 'dasturchi';


-- 8
SELECT *
FROM ishchilar
WHERE bolim = 'IT';


-- 9
SELECT *
FROM ishchilar
WHERE yoshi = 30;


-- 10
SELECT *
FROM ishchilar
WHERE yoshi > 25;


-- 11
SELECT *
FROM ishchilar
WHERE yoshi < 28;


-- 12
SELECT *
FROM ishchilar
WHERE maosh = 600;


-- 13
SELECT *
FROM ishchilar
WHERE maosh > 600;


-- 14
SELECT *
FROM ishchilar
WHERE maosh < 650;


-- 15
SELECT *
FROM ishchilar
WHERE bolim = 'Finance';


-- 16
SELECT *
FROM ishchilar
WHERE lavozim = 'menejer';


-- 17
SELECT *
FROM ishchilar
WHERE lavozim = 'menejer'
  AND bolim = 'Management';


-- 18
SELECT *
FROM ishchilar
WHERE bolim = 'IT'
  AND lavozim = 'dasturchi';


-- 19
SELECT *
FROM ishchilar
WHERE bolim = 'IT'
  AND yoshi > 25;


-- 20
SELECT *
FROM ishchilar
WHERE bolim = 'Finance'
  AND maosh > 650;


-- 21
SELECT *
FROM ishchilar
WHERE yoshi > 25
  AND maosh > 600;


-- 22
SELECT *
FROM ishchilar
WHERE yoshi >= 30;


-- 23
SELECT *
FROM ishchilar
WHERE bolim IN ('HR', 'Finance');


-- 24
SELECT *
FROM ishchilar
WHERE lavozim IN ('dasturchi', 'dizayner');


-- 25
SELECT *
FROM ishchilar
WHERE yoshi < 25
   OR maosh > 700;


-- 26
SELECT *
FROM ishchilar
WHERE bolim != 'IT';


-- 27
SELECT *
FROM ishchilar
WHERE lavozim != 'menejer';


-- 28
SELECT *
FROM ishchilar
WHERE maosh != 600;


-- 29
SELECT *
FROM ishchilar
WHERE yoshi > 25
  AND yoshi < 30;


-- 30
SELECT *
FROM ishchilar
WHERE maosh > 600
  AND maosh < 700;


-- 31
SELECT ismi, maosh
FROM ishchilar
WHERE bolim = 'IT'
  AND maosh > 600;


-- 32
SELECT ismi, lavozim
FROM ishchilar
WHERE bolim = 'Finance';


-- 33
SELECT ismi
FROM ishchilar
WHERE yoshi > 28;


-- 34
SELECT *
FROM ishchilar
WHERE lavozim = 'dasturchi'
  AND yoshi > 24;


-- 35
SELECT *
FROM ishchilar
WHERE bolim = 'Management'
  AND maosh > 700;
