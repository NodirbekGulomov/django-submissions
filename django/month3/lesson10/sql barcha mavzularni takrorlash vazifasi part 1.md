1.  kutubxona\_db nomli database yarating va unga ulang.  
2. kitoblar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * nom VARCHAR(100) NOT NULL  
   * muallif VARCHAR(100) NOT NULL  
   * janr VARCHAR(50)  
   * narx DECIMAL(10,2) CHECK (narx \> 0\)  
   * soni INT DEFAULT 0 CHECK (soni \>= 0\)  
   * chop\_sana DATE  
   * til VARCHAR(30) DEFAULT 'O‘zbek'  
   * nashriyot\_id INT  
   * yaratilgan\_vaqt TIMESTAMP DEFAULT CURRENT\_TIMESTAMP  
3. nashriyotlar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * nomi VARCHAR(100) UNIQUE NOT NULL  
   * shahar VARCHAR(50)  
4. kitoblar jadvalidagi nashriyot\_id ustuniga FOREIGN KEY qo‘shing va u nashriyotlar(id) ga bog‘lansin.  
5. nashriyotlar jadvaliga quyidagi ma’lumotlarni qo‘shing:  
   * ('Yangi Asr', 'Toshkent')  
   * ('Bilim', 'Samarqand')  
   * ('Ilm Ziyo', 'Buxoro')  
6. kitoblar jadvaliga quyidagi ma’lumotlarni qo‘shing:  
   * ('SQL Asoslari', 'Ali Valiyev', 'Ta’lim', 120000, 10, '2023-01-10', 'O‘zbek', 1\)  
   * ('Python Boshlanish', 'Gulnoza Karimova', 'Ta’lim', 150000, 5, '2022-05-15', 'O‘zbek', 2\)  
   * ('Matematika 101', 'Jasur Ergashev', 'Fan', 90000, 8, '2021-09-01', 'O‘zbek', 1\)  
   * ('Ingliz Tili', 'Malika Tursunova', 'Til', 110000, 12, '2020-02-20', 'Ingliz', 3\)  
   * ('Java Darslari', 'Sardor Qodirov', 'Ta’lim', 170000, 4, '2024-03-11', 'O‘zbek', 2\)  
7. barcha kitoblarni SELECT orqali chiqaring.  
8. faqat nomi va narxi ustunlarini chiqaring.  
9. narxi 100000 dan katta bo‘lgan kitoblarni toping.  
10. soni 5 dan kam bo‘lgan kitoblarni toping.  
11. janri "Ta’lim" bo‘lgan kitoblarni chiqaring.  
12. nomida "SQL" so‘zi qatnashgan kitoblarni LIKE yordamida toping.  
13. muallifi "Ali" bilan boshlanadigan kitoblarni toping.  
14. chop\_sana 2022-yildan keyin bo‘lgan kitoblarni chiqaring.  
15. narx bo‘yicha o‘sish tartibida saralang.  
16. chop\_sana bo‘yicha eng yangi kitoblarni kamayish tartibida chiqaring.  
17. eng qimmat 3 ta kitobni LIMIT yordamida chiqaring.  
18. 2 ta kitobni tashlab, keyingi 2 tasini OFFSET bilan chiqaring.  
19. narxi 120000 bo‘lgan kitob narxini 130000 ga UPDATE qiling.  
20. soni 0 bo‘lgan kitoblarni 3 taga UPDATE qiling.  
21. tili "Ingliz" bo‘lgan kitoblarni DELETE qiling.  
22. jami kitoblar sonini COUNT orqali toping.  
23. barcha kitoblar narxining o‘rtachasini AVG bilan toping.  
24. eng arzon va eng qimmat kitob narxlarini MIN va MAX bilan toping.  
25. ombordagi umumiy nusxalar sonini SUM orqali hisoblang.  
26. har bir janr bo‘yicha nechta kitob borligini GROUP BY bilan chiqaring.  
27. faqat 1 tadan ko‘p kitobga ega janrlarni HAVING bilan chiqaring.  
28. kitoblar va nashriyotlar jadvalini INNER JOIN qilib, kitob nomi, muallif va nashriyot nomini chiqaring.  
29. qaysi nashriyot nechta kitob chiqarganini GROUP BY va JOIN bilan toping.  
30. chop\_sana dan yilni EXTRACT yordamida alohida chiqaring.  
31. hozirgi sana bilan kitob chop\_sana orasidagi farqni toping.  
32. oxirgi 3 yil ichida chop etilgan kitoblarni toping.  
33. yangi kitob qo‘shing, bunda til ustunini bermang va DEFAULT qiymat qanday ishlashini kuzating.  
34. narxi manfiy bo‘lgan kitob qo‘shishga urinib, CHECK constraint qanday ishlashini tekshiring.  
35. mavjud bo‘lmagan nashriyot\_id bilan kitob qo‘shishga urinib, FOREIGN KEY constraint qanday ishlashini tekshiring.  
36. nomi bo‘yicha alifbo tartibida saralab, faqat birinchi 4 ta kitobni chiqaring.  
37. har bir nashriyotdagi kitoblarning o‘rtacha narxini toping.  
38. "Ta’lim" janridagi kitoblar ichidan o‘rtacha narxdan qimmat bo‘lganlarini toping.  
39. 2023-yilda chop etilgan kitoblar sonini toping.  
40. barcha topshiriqlarni bajarib bo‘lgach, talabalar bilan har bir query nima uchun aynan shunday yozilganini og‘zaki tushuntirib bering.

