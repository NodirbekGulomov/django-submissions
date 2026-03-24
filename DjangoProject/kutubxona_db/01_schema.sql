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
