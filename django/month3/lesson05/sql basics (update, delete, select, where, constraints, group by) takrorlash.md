### **1\. Talabalar tizimi (talabalar\_db)**

1. talabalar\_db nomli database yarating va unga ulaning  
2. talabalar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id (serial primary key)  
   * ism (varchar)  
   * familiya (varchar)  
   * yosh (int)  
   * kurs (int)  
   * ortacha\_baho (decimal)  
   * stipendiya (int)  
   * yonalish (varchar)  
3. jadvalga quyidagi ma’lumotlarni qo‘shing:  
   * ('Ali', 'Valiyev', 20, 2, 85.5, 500000, 'Dasturlash')  
   * ('Vali', 'Aliyev', 22, 3, 70.0, 300000, 'Matematika')  
   * ('Sami', 'Karimov', 19, 1, 90.2, 600000, 'Dasturlash')  
   * ('Laylo', 'Tursunova', 21, 3, 88.8, 550000, 'Fizika')  
   * ('Jasur', 'Xolmatov', 23, 4, 60.5, 200000, 'Matematika')  
   * ('Malika', 'Rasulova', 20, 2, 95.0, 700000, 'Dasturlash')  
   * ('Aziz', 'Qodirov', 22, 3, 77.7, 350000, 'Fizika')  
   * ('Dilnoza', 'Saidova', 21, 2, 82.3, 400000, 'Dasturlash')  
4. quyidagi so‘rovlarni yozing:  
   * barcha talabalarni chiqarish  
   * faqat ism va familiyani chiqarish  
   * yoshi 21 dan katta talabalarni topish  
   * kursi 2 bo‘lgan talabalarni chiqarish  
   * ortacha\_baho 80 dan yuqori bo‘lganlarni chiqarish  
   * yonalishi 'Dasturlash' bo‘lganlarni chiqarish  
   * familiyasi 'ov' bilan tugaydigan talabalarni topish  
   * ismi 'A' harfi bilan boshlanadigan talabalarni chiqarish  
   * stipendiyasi 400000 dan katta bo‘lganlarni stipendiya bo‘yicha kamayish tartibida chiqarish  
   * ortacha\_baho bo‘yicha o‘sish tartibida saralash  
   * eng yuqori 3 ta bahoga ega talabani chiqarish  
   * 2 ta talabani tashlab keyingi 3 tasini chiqarish  
   * barcha talabalar sonini hisoblash  
   * o‘rtacha bahoni hisoblash  
   * eng yuqori va eng past bahoni topish  
   * jami stipendiya summasini hisoblash  
   * har bir yonalish bo‘yicha talabalar sonini chiqarish  
   * har bir kurs bo‘yicha o‘rtacha bahoni hisoblash  
   * faqat o‘rtacha bahosi 80 dan yuqori bo‘lgan yonalishlarni chiqarish  
   * 2 tadan kam talaba bo‘lgan yonalishlarni chiqarish  
   * stipendiyasi 300000 dan kam bo‘lgan talabalar stipendiyasini 350000 ga yangilang  
   * yonalishi 'Matematika' bo‘lgan va bahosi 70 dan past talabalarni o‘chiring  
   * yangi ustun qo‘shing: telefon (varchar)  
   * barcha talabalar uchun telefon qiymatini 'nomalum' qilib yangilang  
   * ortacha\_baho 90 dan yuqori bo‘lgan talabalarni alohida chiqarish va ularni "a’lochi" deb izohlash (select ichida alias ishlatish orqali)

### **2\. Kutubxona tizimi (kutubxona\_db)**

1. kutubxona\_db nomli database yarating va unga ulaning  
2. kitoblar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id (primary key, auto increment)  
   * nomi (varchar)  
   * muallif (varchar)  
   * yil (int)  
   * janr (varchar)  
   * sahifalar\_soni (int)  
   * narx (decimal)  
   * mavjud (boolean)  
   * til (varchar)  
3. jadvalga quyidagi ma’lumotlarni qo‘shing:  
   * ('Shaytanat', 'Abdulla Qodiriy', 1927, 'Roman', 300, 45000, true, 'O‘zbek')  
   * ('Alkimyogar', 'Paulo Coelho', 1988, 'Fantastika', 180, 60000, true, 'Ingliz')  
   * ('Otgan kunlar', 'Sadriddin Ayni', 1910, 'Roman', 250, 35000, false, 'O‘zbek')  
   * ('Dunyo tarixi', 'Yuval Noah Harari', 2014, 'Tarix', 500, 90000, true, 'Ingliz')  
   * ('Qizil olma', 'Samiha Zafar', 2020, 'Detektiv', 200, 40000, true, 'O‘zbek')  
   * ('Hayotning ma’nosi', 'Viktor Frankl', 1946, 'Psixologiya', 220, 55000, false, 'Nemis')  
   * ('Fahrenheit 451', 'Ray Bradbury', 1953, 'Fantastika', 150, 50000, true, 'Ingliz')  
   * ('Sevgi va do‘stlik', 'Malika Rasulova', 2018, 'Roman', 210, 38000, true, 'O‘zbek')  
4. quyidagi so‘rovlarni yozing:  
   * barcha kitoblarni chiqarish  
   * faqat nomi va muallifni chiqarish  
   * 200 sahifadan ko‘p kitoblarni topish  
   * narxi 50000 dan kam kitoblarni chiqarish  
   * mavjud bo‘lgan kitoblarni chiqarish  
   * janri 'Roman' bo‘lgan kitoblarni chiqarish  
   * muallif nomi 'A' harfi bilan boshlanadigan kitoblarni topish  
   * til bo‘yicha filtrlash: faqat 'O‘zbek' tilidagi kitoblar  
   * narxi bo‘yicha kamayish tartibida saralash  
   * yil bo‘yicha o‘sish tartibida saralash  
   * eng yangi 3 ta kitobni chiqarish  
   * 2 ta kitobni tashlab keyingi 3 tasini chiqarish (limit \+ offset)  
   * jami kitoblar sonini hisoblash  
   * o‘rtacha sahifalar sonini hisoblash  
   * eng qimmat va eng arzon kitobni topish  
   * jami narxni hisoblash  
   * har bir janr bo‘yicha kitoblar sonini chiqarish  
   * har bir muallif bo‘yicha o‘rtacha narxni hisoblash  
   * faqat jami sahifalari 200 dan yuqori bo‘lgan janrlarni chiqarish  
   * 1 tadan kam kitob bo‘lgan mualliflarni chiqarish  
   * mavjudligi false bo‘lgan kitoblarni mavjud \= true qilib yangilash  
   * narxi 40000 dan kam kitoblarni narxini 45000 ga oshirish  
   * yil 1950 dan oldingi kitoblarni o‘chirish  
   * yangi ustun qo‘shing: format (varchar)  
   * barcha kitoblar uchun formatni 'qog‘oz' qilib yangilang  
   * sahifalar\_soni 300 dan yuqori bo‘lgan kitoblarni alohida chiqarish va ularni "uzun kitoblar" deb alias bilan nomlang

### **3\. Sport turnirlari tizimi (sport\_db)**

1. sport\_db nomli database yarating va unga ulaning  
2. musobaqalar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id (primary key, auto increment)  
   * sport\_turi (varchar)  
   * jamoa\_nomi (varchar)  
   * chempionat (varchar)  
   * yili (int)  
   * ochkolari (int)  
   * gol\_soni (int)  
   * maglubiyatlar\_soni (int)  
   * uy\_ziyorati (boolean)  
3. jadvalga quyidagi ma’lumotlarni qo‘shing:  
   * ('Futbol', 'Real Madrid', 'La Liga', 2023, 82, 95, 10, true)  
   * ('Futbol', 'Barcelona', 'La Liga', 2023, 78, 88, 12, false)  
   * ('Basketbol', 'Lakers', 'NBA', 2023, 60, 2300, 22, true)  
   * ('Basketbol', 'Celtics', 'NBA', 2023, 58, 2250, 24, false)  
   * ('Tennis', 'Novak Djokovic', 'Wimbledon', 2023, 5, 20, 0, true)  
   * ('Tennis', 'Rafael Nadal', 'Roland Garros', 2023, 4, 18, 1, false)  
   * ('Futbol', 'Manchester United', 'Premier League', 2023, 70, 80, 15, true)  
   * ('Futbol', 'Chelsea', 'Premier League', 2023, 65, 75, 18, false)  
4. quyidagi so‘rovlarni yozing:  
   * barcha jamoa va sportchilarni chiqarish  
   * faqat sport\_turi va jamoa\_nomi/sportchi nomini chiqarish  
   * ochkosi 70 dan yuqori bo‘lganlarni chiqarish  
   * gol\_soni 80 dan kam bo‘lganlarni topish  
   * uy\_ziyorati true bo‘lganlarni chiqarish  
   * sport\_turi 'Futbol' bo‘lganlarni chiqarish  
   * jamoa\_nomi/ism 'M' harfi bilan boshlanadiganlarni topish  
   * ochkolar bo‘yicha kamayish tartibida saralash  
   * yili bo‘yicha o‘sish tartibida saralash  
   * eng yuqori ochkoga ega 3 ta jamoa/sportchini chiqarish  
   * limit va offset ishlatib, 2 ta jamoani tashlab keyingi 3 tasini chiqarish  
   * jami musobaqalar sonini hisoblash  
   * o‘rtacha gol\_soni va ochkolarni hisoblash  
   * eng kam va eng ko‘p gol\_soni bo‘lganlarni topish  
   * jami ochkolar summasini hisoblash  
   * har bir sport\_turi bo‘yicha musobaqalar sonini chiqarish  
   * har bir chempionat bo‘yicha o‘rtacha ochkolarni hisoblash  
   * faqat ochkosi 60 dan yuqori bo‘lgan sport\_turlarni chiqarish  
   * 1 tadan kam musobaqa bo‘lgan chempionatlarni chiqarish  
   * uy\_ziyorati false bo‘lganlarni true qilib yangilang  
   * ochkosi 65 dan kam bo‘lganlarni 70 ga oshiring  
   * gol\_soni 20 dan kam bo‘lganlarni o‘chiring  
   * yangi ustun qo‘shing: murabbiy (varchar)  
   * barcha jamoalar va sportchilar uchun murabbiyni 'nomalum' qilib yangilang  
   * gol\_soni 90 dan yuqori bo‘lganlarni alohida chiqarish va ularni “top scorer” deb alias bilan nomlang

