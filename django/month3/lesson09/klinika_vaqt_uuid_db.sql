-- =============================================================================
-- 1-QISM: Ma'lumotlar Bazasini Yaratish va Ulanish
-- =============================================================================

-- 1. `klinika_vaqt_uuid_db` nomli database yaratish va unga ulanish.
CREATE DATABASE klinika_vaqt_uuid_db;

-- Bazaga ulanish komandasi (psql uchun):
\c klinika_vaqt_uuid_db


-- =============================================================================
-- 2-QISM: Jadvallarni Yaratish (DDL)
-- =============================================================================

-- 2. `bemorlar` nomli jadval yaratish.
CREATE TABLE bemorlar (
    bemor_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ism VARCHAR(50) NOT NULL,
    familiya VARCHAR(50) NOT NULL,
    tugilgan_sana DATE NOT NULL,
    royxatdan_otgan_vaqt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. `qabullar` nomli jadval yaratish.
CREATE TABLE qabullar (
    qabul_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    bemor_id UUID,
    qabul_sana DATE NOT NULL,
    boshlanish_vaqti TIME NOT NULL,
    davomiylik INTERVAL NOT NULL,
    yaratilgan_vaqt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_bemor
        FOREIGN KEY (bemor_id) 
        REFERENCES bemorlar(bemor_id)
        ON DELETE CASCADE
);


-- =============================================================================
-- 3-QISM: Ma'lumotlarni Kiritish (DML - INSERT)
-- =============================================================================

-- 4. `bemorlar` jadvaliga bemor qo'shish.
INSERT INTO bemorlar (ism, familiya, tugilgan_sana, royxatdan_otgan_vaqt)
VALUES 
    ('Ali', 'Valiyev', '1990-05-15', '2026-04-01 09:00:00'),
    ('Olim', 'Sodiqov', '1985-11-20', '2026-04-01 10:30:00'),
    ('Zuhra', 'Karimova', '1995-02-10', '2026-04-02 08:15:00'),
    ('Jasur', 'Hamrayev', '2000-04-03', '2026-04-02 14:45:00'),
    ('Malika', 'Abduvohidova', '1992-12-05', '2026-04-03 11:20:00'),
    ('Sardor', 'Rustamov', '1988-03-30', '2026-04-03 16:10:00'),
    ('Nigora', 'Toshpo''latova', '1998-08-12', '2026-04-04 10:05:00');

-- 5. `qabullar` jadvaliga qabul ma'lumotini qo'shish.
INSERT INTO qabullar (bemor_id, qabul_sana, boshlanish_vaqti, davomiylik, yaratilgan_vaqt)
VALUES 
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Ali'),    '2026-04-10', '09:00:00', INTERVAL '30 minutes', CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Olim'),   '2026-04-10', '09:45:00', INTERVAL '45 minutes', CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Zuhra'),  '2026-04-10', '11:00:00', INTERVAL '1 hour',     CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Jasur'),  '2026-04-11', '14:00:00', INTERVAL '1 hour 30 minutes', CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Malika'), '2026-04-11', '16:00:00', INTERVAL '30 minutes', CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Sardor'), '2026-04-12', '10:00:00', INTERVAL '1 hour',     CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Nigora'), '2026-04-12', '11:30:00', INTERVAL '45 minutes', CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Ali'),    '2026-04-13', '08:30:00', INTERVAL '30 minutes', CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Olim'),   '2026-04-13', '15:00:00', INTERVAL '1 hour 30 minutes', CURRENT_TIMESTAMP),
    ((SELECT bemor_id FROM bemorlar WHERE ism = 'Zuhra'),  '2026-04-14', '09:00:00', INTERVAL '1 hour',     CURRENT_TIMESTAMP);


-- =============================================================================
-- 4-QISM: Ma'lumotlarni Tanlash va Filtrlash (DML - SELECT & UPDATE)
-- =============================================================================

-- 6. Barcha bemorlarning ismi, tug'ilgan sanasi va yoshi nechchi kun ekanini chiqarish.
SELECT 
    ism AS "Ismi",
    familiya AS "Familiya",
    tugilgan_sana AS "Tug'ilgan sana",
    CURRENT_DATE - tugilgan_sana AS "Yoshi (kun hisobida)"
FROM bemorlar;

-- 7. Bugungi kundan oldin tug'ilgan va yoshi 18 yoshdan katta bemorlarni topish.
SELECT *
FROM bemorlar
WHERE TO_CHAR(tugilgan_sana, 'MM DD') < TO_CHAR(CURRENT_DATE, 'MM DD')
  AND AGE(CURRENT_DATE, tugilgan_sana) > INTERVAL '18 years';

-- 8. `royxatdan_otgan_vaqt` bo'yicha eng oxirgi ro'yxatdan o'tgan 3 ta bemorni chiqarish.
SELECT *
FROM bemorlar
ORDER BY royxatdan_otgan_vaqt DESC
LIMIT 3;

-- 9. Har bir qabul uchun qachon tugashini hisoblab chiqarish.
SELECT 
    qabul_id AS "Qabul UUID",
    boshlanish_vaqti + davomiylik AS "Tugash vaqti"
FROM qabullar;

-- 10. Soat 12:00 dan keyin boshlanadigan qabullarni chiqarish.
SELECT *
FROM qabullar
WHERE boshlanish_vaqti > '12:00:00';

-- 11. Davomiyligi 1 soatdan uzun bo'lgan qabullarni topish.
SELECT *
FROM qabullar
WHERE davomiylik > INTERVAL '1 hour';

-- 12. Har bir qabul uchun `TIMESTAMP` ko'rinishida to'liq boshlanish vaqtini yasash.
SELECT 
    qabul_id AS "Qabul UUID",
    qabul_sana + boshlanish_vaqti AS "Qabul boshlanish vaqti"
FROM qabullar;

-- 13. Har bir qabul yaratilganidan qabul boshlanishigacha qancha vaqt borligini hisoblash.
SELECT 
    qabul_id AS "Qabul UUID",
    (qabul_sana + boshlanish_vaqti) - yaratilgan_vaqt AS "Qabul boshlanishiga qolgan vaqt"
FROM qabullar;

-- 14. Ertangi kun uchun rejalashtirilgan qabullarni chiqarish.
SELECT *
FROM qabullar
WHERE qabul_sana = CURRENT_DATE + 1;

-- 15. Oxirgi 7 kun ichida ro'yxatdan o'tgan bemorlarni topish.
SELECT *
FROM bemorlar
WHERE royxatdan_otgan_vaqt >= CURRENT_DATE - INTERVAL '7 days';

-- 16. `INTERVAL '15 minutes'` qo'shib, barcha qabul boshlanish vaqtlarini 15 minutga surish.
UPDATE qabullar
SET boshlanish_vaqti = boshlanish_vaqti + INTERVAL '15 minutes';

-- 17. Eng uzoq davom etadigan qabulni topish.
SELECT *
FROM qabullar
ORDER BY davomiylik DESC
LIMIT 1;

-- 18. Har bir bemorning tug'ilgan sanasidan bugungacha nechchi yil, oy, kun o'tganini chiqarish.
SELECT 
    ism AS "Bemor ismi",
    familiya AS "Familiya",
    AGE(CURRENT_DATE, tugilgan_sana) AS "Yoshi"
FROM bemorlar;

-- 19. `UUID` bo'yicha aniq bitta bemorni qidirish.
-- Eslatma: Jadvaldan tasodifiy ravishda 1 ta bemorni tanlab, uning UUID si bo'yicha qidirish.
SELECT *
FROM bemorlar
WHERE bemor_id = (
    SELECT bemor_id
    FROM bemorlar
    LIMIT 1
);

-- 20. Bemorning barcha qabullarini sana va vaqt bo'yicha tartiblab chiqarish.
SELECT *
FROM qabullar
ORDER BY qabul_sana, boshlanish_vaqti;

-- 21. Bir kunda nechta qabul bo'lganini `GROUP BY qabul_sana` orqali hisoblash.
SELECT 
    qabul_sana AS "Qabul sanasi",
    COUNT(*) AS "Qabul soni"
FROM qabullar
GROUP BY qabul_sana;

-- 22. Har bir kun bo'yicha jami qabul davomiyligini hisoblash.
SELECT 
    qabul_sana AS "Qabul sanasi",
    SUM(davomiylik) AS "Umumiy davomiylik"
FROM qabullar
GROUP BY qabul_sana;

-- 23. Ertalab 09:00 dan 12:00 oralig'idagi qabullarni chiqarish.
SELECT *
FROM qabullar
WHERE boshlanish_vaqti BETWEEN '09:00:00' AND '12:00:00';

-- 24. Kechki vaqtga (17:00 dan keyin) tushgan qabullarni chiqarish.
SELECT *
FROM qabullar
WHERE boshlanish_vaqti > '17:00:00';

-- 25. Bemorlarning tug'ilgan kuniga keyingi tug'ilgan kungacha nechta kun qolganini hisoblash.
SELECT 
    ism AS "Ismi",
    familiya AS "Familiya",
    tugilgan_sana AS "Tug'ilgan sana",
    (
        tugilgan_sana + (
            EXTRACT(YEAR FROM AGE(CURRENT_DATE, tugilgan_sana)) + 1
        ) * INTERVAL '1 year'
    )::DATE - CURRENT_DATE AS "Keyingi tug'ilgan kungacha qolgan kunlar"
FROM bemorlar;

-- 26. `TIMESTAMP` ustunidan faqat sana qismini chiqarish.
SELECT 
    bemor_id AS "Bemor UUID",
    royxatdan_otgan_vaqt::DATE AS "Bemor ro'yxatdan o'tgan sana"
FROM bemorlar;

-- 27. `TIMESTAMP` ustunidan faqat vaqt qismini chiqarish.
SELECT 
    bemor_id AS "Bemor UUID",
    royxatdan_otgan_vaqt::TIME AS "Bemor ro'yxatdan o'tgan vaqt"
FROM bemorlar;

-- 28. Qabul boshlanishidan 10 minut oldingi eslatma vaqtini hisoblash.
SELECT 
    qabul_id AS "Qabul UUID",
    boshlanish_vaqti - INTERVAL '10 minutes' AS "Eslatma vaqti"
FROM qabullar;

-- 29. Davomiyligi `INTERVAL '45 minutes'` dan kichik qabullarni toping.
SELECT *
FROM qabullar
WHERE davomiylik < INTERVAL '45 minutes';

-- 30. Bemorlar orasida eng katta va eng kichik yoshdagi odamlarni toping.
SELECT *
FROM bemorlar
WHERE tugilgan_sana = (SELECT MAX(tugilgan_sana) FROM bemorlar)
   OR tugilgan_sana = (SELECT MIN(tugilgan_sana) FROM bemorlar);