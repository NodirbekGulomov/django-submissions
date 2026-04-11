1. `klinika_vaqt_uuid_db` nomli database yarating va unga ulaning.  
2. `bemorlar` nomli jadval yarating. Unda quyidagi ustunlar bo‘lsin:  
   * `bemor_id UUID PRIMARY KEY`  
   * `ism VARCHAR(50)`  
   * `familiya VARCHAR(50)`  
   * `tugilgan_sana DATE`  
   * `royxatdan_otgan_vaqt TIMESTAMP`  
3. `qabullar` nomli jadval yarating. Unda quyidagi ustunlar bo‘lsin:  
   * `qabul_id UUID PRIMARY KEY`  
   * `bemor_id UUID`  
   * `qabul_sana DATE`  
   * `boshlanish_vaqti TIME`  
   * `davomiylik INTERVAL`  
   * `yaratilgan_vaqt TIMESTAMP`  
   * `FOREIGN KEY (bemor_id) REFERENCES bemorlar(bemor_id)`  
4. `bemorlar` jadvaliga kamida 7 ta bemor qo‘shing. `UUID` qiymatlarni `gen_random_uuid()` orqali yarating. Tug‘ilgan sanalar turli yillarda bo‘lsin. Ro‘yxatdan o‘tgan vaqtlar esa turli kun va soatlarda bo‘lsin.  
5. `qabullar` jadvaliga kamida 10 ta qabul ma’lumotini qo‘shing. Har bir qabul uchun:  
   * qabul sanasi  
   * boshlanish vaqti  
   * `30 minutes`, `45 minutes`, `1 hour`, `1 hour 30 minutes` kabi `INTERVAL`  
   * yaratilgan timestamp  
      bo‘lsin.  
6. Barcha bemorlarning ismi, tug‘ilgan sanasi va yoshi nechchi kun ekanini chiqaruvchi so‘rov yozing.  
7. Bugungi kundan oldin tug‘ilgan va yoshi 18 yoshdan katta bemorlarni toping.  
8. `royxatdan_otgan_vaqt` bo‘yicha eng oxirgi ro‘yxatdan o‘tgan 3 ta bemorni chiqaring.  
9. Har bir qabul uchun qachon tugashini hisoblab chiqaring:  
   * `boshlanish_vaqti + davomiylik`  
10. Soat 12:00 dan keyin boshlanadigan qabullarni chiqaring.  
11. Davomiyligi 1 soatdan uzun bo‘lgan qabullarni toping.  
12. Har bir qabul uchun `TIMESTAMP` ko‘rinishida to‘liq boshlanish vaqtini yasang:  
* `qabul_sana + boshlanish_vaqti`  
13. Har bir qabul yaratilganidan qabul boshlanishigacha qancha vaqt borligini hisoblang.  
14. Ertangi kun uchun rejalashtirilgan qabullarni chiqaring.  
15. Oxirgi 7 kun ichida ro‘yxatdan o‘tgan bemorlarni toping.  
16. `INTERVAL '15 minutes'` qo‘shib, barcha qabul boshlanish vaqtlarini 15 minutga suring.  
17. Eng uzoq davom etadigan qabulni toping.  
18. Har bir bemorning tug‘ilgan sanasidan bugungacha nechchi yil, oy, kun o‘tganini chiqaring.  
19. `UUID` bo‘yicha aniq bitta bemorni qidiruvchi so‘rov yozing.  
20. Bemorning barcha qabullarini sana va vaqt bo‘yicha tartiblab chiqaring.  
21. Bir kunda nechta qabul bo‘lganini `GROUP BY qabul_sana` orqali hisoblang.  
22. Har bir kun bo‘yicha jami qabul davomiyligini hisoblang.  
23. Ertalab 09:00 dan 12:00 oralig‘idagi qabullarni chiqaring.  
24. Kechki vaqtga (17:00 dan keyin) tushgan qabullarni chiqaring.  
25. Bemorlarning tug‘ilgan kuniga keyingi tug‘ilgan kungacha nechta kun qolganini hisoblang.  
26. `TIMESTAMP` ustunidan faqat sana qismini chiqaruvchi so‘rov yozing.  
27. `TIMESTAMP` ustunidan faqat vaqt qismini chiqaruvchi so‘rov yozing.  
28. Qabul boshlanishidan 10 minut oldingi eslatma vaqtini hisoblang.  
29. Davomiyligi `INTERVAL '45 minutes'` dan kichik qabullarni toping.  
30. Bemorlar orasida eng katta va eng kichik yoshdagi odamlarni toping.