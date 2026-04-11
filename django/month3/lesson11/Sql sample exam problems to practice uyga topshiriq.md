1. restoran\_db nomli database yarating va unga ulang.  
2. kategoriyalar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * nomi VARCHAR(50) UNIQUE NOT NULL  
3. taomlar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * nomi VARCHAR(50) NOT NULL  
   * narx DECIMAL(10,2) CHECK (narx \> 0\)  
   * porsiya\_soni INT CHECK (porsiya\_soni \>= 0\)  
   * tayyorlangan\_sana DATE  
   * kategoriya\_id INT  
   * holat VARCHAR(20) DEFAULT 'Mavjud'  
4. taomlar jadvalidagi kategoriya\_id ustuniga FOREIGN KEY qo‘shing va u kategoriyalar(id) ga bog‘lansin. So‘ng quyidagi ma’lumotlarni kiriting:  
   * kategoriyalar: ('Milliy'), ('Fast Food'), ('Ichimlik')  
   * taomlar:  
     * ('Osh', 35000, 20, '2024-10-01', 1, 'Mavjud')  
     * ('Lavash', 28000, 15, '2024-10-02', 2, 'Mavjud')  
     * ('Cola', 10000, 30, '2024-10-03', 3, 'Tugagan')  
     * ('Somsa', 12000, 25, '2024-10-04', 1, 'Mavjud')  
     * ('Burger', 30000, 10, '2024-10-05', 2, 'Mavjud')  
5. narxi 20000 dan katta bo‘lgan taomlarni nomi va narxi bilan chiqaring, natijani narx bo‘yicha kamayish tartibida saralang.  
6. nomi "B" harfi bilan boshlanadigan yoki porsiya\_soni 20 dan katta bo‘lgan taomlarni toping.  
7. kategoriyalar kesimida nechta taom borligini GROUP BY orqali chiqaring va faqat 1 tadan ko‘p taom bor kategoriyalarni HAVING bilan qoldiring.  
8. taomlar va kategoriyalar jadvalini INNER JOIN qilib, taom nomi, kategoriya nomi va tayyorlangan\_sana ni chiqaring.  
9. oxirgi tayyorlangan 3 ta taomni LIMIT yordamida chiqaring, keyin 1 tasini tashlab keyingi 2 tasini OFFSET bilan chiqaring.  
10. "Tugagan" holatdagi taomlarni o‘chirib tashlang, so‘ng qolgan taomlar bo‘yicha o‘rtacha narxni AVG bilan hisoblang.

1.  kutubxona\_raqamli\_db nomli database yarating va unga ulang.  
2. kitoblar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * nomi VARCHAR(100) NOT NULL  
   * janr VARCHAR(50)  
   * narx DECIMAL(10,2) CHECK (narx \> 0\)  
   * nusxa\_soni INT DEFAULT 0 CHECK (nusxa\_soni \>= 0\)  
   * chop\_sana DATE  
   * holat VARCHAR(20) DEFAULT 'Mavjud'  
3. foydalanuvchilar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * ism VARCHAR(50) NOT NULL  
   * yosh INT CHECK (yosh \> 0\)  
   * a’zolik\_sana DATE  
   * faollik VARCHAR(20) DEFAULT 'Faol'  
4. qarzlar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * kitob\_id INT  
   * foydalanuvchi\_id INT  
   * qarz\_sana DATE  
   * qayt\_sana DATE  
   * holat VARCHAR(20) DEFAULT 'Qaytarilmagan'  
5. qarzlar jadvalidagi kitob\_id FOREIGN KEY kitoblar(id) ga, foydalanuvchi\_id FOREIGN KEY foydalanuvchilar(id) ga bog‘lanishi kerak.  
6. ma’lumotlarni qo‘shing:  
   * kitoblar:  
     * ('SQL Asoslari', 'Ta’lim', 120000, 10, '2023-01-10', 'Mavjud')  
     * ('Python Boshlanish', 'Ta’lim', 150000, 5, '2022-05-15', 'Mavjud')  
     * ('Matematika 101', 'Fan', 90000, 8, '2021-09-01', 'Mavjud')  
     * ('Ingliz Tili', 'Til', 110000, 12, '2020-02-20', 'Mavjud')  
   * foydalanuvchilar:  
     * ('Ali', 20, '2024-01-01', 'Faol')  
     * ('Vali', 22, '2024-02-01', 'Faol')  
     * ('Gulnoza', 19, '2024-03-01', 'Faol')  
   * qarzlar:  
     * (1, 1, '2024-10-01', '2024-10-10', 'Qaytarilmagan')  
     * (2, 2, '2024-10-03', '2024-10-13', 'Qaytarilgan')  
     * (3, 3, '2024-10-05', NULL, 'Qaytarilmagan')  
7. hozirgi qarzlarni SELECT orqali chiqaring: kitob nomi, foydalanuvchi ismi, qarz\_sana, qayt\_sana.  
8. qaytarilmagan kitoblarni toping va foydalanuvchi yoshiga qarab kamayish tartibida saralang.  
9. har bir foydalanuvchi bo‘yicha jami qarzlangan kitoblar sonini GROUP BY bilan chiqaring, faqat 1 tadan ko‘p kitob qarzdorligi bo‘lganlarni HAVING bilan qoldiring.  
10. hozirgi sana bilan qarz\_sana orasidagi kun farqini hisoblab, 7 kundan ortiq kechiktirilgan qarzlarni toping, so‘ng ularni holatni 'Kechiktirilgan' deb UPDATE qiling.

1. sayohat\_agency\_db nomli database yarating va unga ulang.  
2. paketlar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * nomi VARCHAR(50) NOT NULL  
   * manzil VARCHAR(100) NOT NULL  
   * narx DECIMAL(10,2) CHECK (narx \> 0\)  
   * davomiylik\_kun INT CHECK (davomiylik\_kun \> 0\)  
   * mavjud\_soni INT DEFAULT 0 CHECK (mavjud\_soni \>= 0\)  
3. mijozlar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * ism VARCHAR(50) NOT NULL  
   * yosh INT CHECK (yosh \> 0\)  
   * a’zolik\_sana DATE  
   * holat VARCHAR(20) DEFAULT 'Faol'  
4. bronlar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id SERIAL PRIMARY KEY  
   * paket\_id INT  
   * mijoz\_id INT  
   * bron\_sana DATE  
   * holat VARCHAR(20) DEFAULT 'Tasdiqlangan'  
5. bronlar jadvalidagi paket\_id FOREIGN KEY paketlar(id) ga, mijoz\_id FOREIGN KEY mijozlar(id) ga bog‘lanishi kerak.  
6. ma’lumotlarni qo‘shing:  
   * paketlar:  
     * ('Toshkent-Turkiya', 'Istanbul', 3000000, 7, 10\)  
     * ('Toshkent-Dubay', 'Dubay', 5000000, 5, 5\)  
     * ('Toshkent-Bali', 'Bali', 8000000, 10, 2\)  
   * mijozlar:  
     * ('Ali', 25, '2024-01-01', 'Faol')  
     * ('Vali', 30, '2024-02-15', 'Faol')  
     * ('Madina', 28, '2024-03-20', 'Faol')  
   * bronlar:  
     * (1, 1, '2024-10-01', 'Tasdiqlangan')  
     * (2, 2, '2024-10-03', 'Tasdiqlangan')  
     * (3, 3, '2024-10-05', 'Bekor qilingan')  
7. hozirgi tasdiqlangan bronlarni SELECT orqali chiqaring: paket nomi, mijoz ismi, bron\_sana, holat.  
8. mavjud\_soni 5 tadan kam bo‘lgan paketlarni toping va narx bo‘yicha kamayish tartibida saralang.  
9. har bir paket bo‘yicha qancha mijoz bron qilganini GROUP BY bilan chiqaring, faqat 1 tadan ko‘p bron bo‘lgan paketlarni HAVING bilan qoldiring.  
10. “Bekor qilingan” holatdagi bronlarni DELETE qiling, so‘ng qolgan bronlar bo‘yicha jami daromadni SUM (narx) bilan hisoblang, har bir paket bo‘yicha JOIN bilan chiqaring.