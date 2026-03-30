CREATE DATABASE sportchilar_db;
CREATE TABLE sportchilar (
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50),
    familiya VARCHAR(50),
    yosh INT,
    sport_turi VARCHAR(20),
    medallar_soni INT,
    reyting INT,
    jamoa VARCHAR(50)
);
INSERT INTO sportchilar (
        ism,
        familiya,
        yosh,
        sport_turi,
        medallar_soni,
        jamoa
    )
VALUES ('Ali', 'Valiyev', 23, 'Futbol', 5, 'Oltin jamoa'),
    (
        'Laylo',
        'Karimova',
        21,
        'Tennis',
        2,
        'Qizil jamoa'
    ),
    (
        'Jasur',
        'Sobirov',
        25,
        'Basketbol',
        3,
        'Moviy jamoa'
    ),
    (
        'Nodir',
        'Xolmatov',
        22,
        'Yengil atletika',
        1,
        'Yashil jamoa'
    ),
    (
        'Diyor',
        'Rasulov',
        24,
        'Suzish',
        4,
        'Sariq jamoa'
    );


--1
ALTER TABLE sportchilar ADD COLUMN reyting INT;