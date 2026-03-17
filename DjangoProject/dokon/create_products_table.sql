CREATE TABLE mahsulotlar
(
    id                 SERIAL PRIMARY KEY,
    nomi               VARCHAR(20),
    kategoriya         VARCHAR(20),
    narx               NUMERIC(6, 2),
    miqdor             INT,
    ishlab_chiqaruvchi VARCHAR(20)
);