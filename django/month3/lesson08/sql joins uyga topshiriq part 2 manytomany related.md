---

1. **kutubxona\_db** nomli database yarating va ulaning  
2. **kitob** nomli jadval yaratilsin, unda quyidagi ustunlar bo‘lsin:  
   1. kitob\_id INT PRIMARY KEY  
   2. nomi VARCHAR(100)  
   3. nashr\_yili INT  
   4. janr VARCHAR(50)  
   5. sahifalar\_soni INT  
3. **muallif** nomli jadval yaratilsin, unda quyidagi ustunlar bo‘lsin:  
   1. muallif\_id INT PRIMARY KEY  
   2. ism VARCHAR(50)  
   3. familiya VARCHAR(50)  
   4. tugilgan\_yil INT  
   5. mamlakat VARCHAR(50)  
4. **kitob\_muallif** nomli jadval yaratilsin (many-to-many relationship uchun):  
   1. kitob\_id INT FOREIGN KEY REFERENCES kitob(kitob\_id)  
   2. muallif\_id INT FOREIGN KEY REFERENCES muallif(muallif\_id)  
5. **kitob** jadvalga quyidagi datalarni qo‘shing:  
    1, 'Dasturlash Asoslari', 2020, 'Texnologiya', 350  
    2, 'Ma’lumotlar Bazalari', 2021, 'Texnologiya', 280  
    3, 'Web Dasturlash', 2019, 'Texnologiya', 420  
    4, 'Python Avtomatlashtirish', 2022, 'Texnologiya', 300  
    5, 'Ona Tili Qoidalari', 2018, 'Adabiyot', 200  
6. **muallif** jadvalga quyidagi datalarni qo‘shing:  
    1, 'Ali', 'Karimov', 1985, 'O‘zbekiston'  
    2, 'Nilufar', 'Toshpulatova', 1990, 'O‘zbekiston'  
    3, 'Sardor', 'Jalolov', 1982, 'O‘zbekiston'  
    4, 'Shahlo', 'Xolmatova', 1975, 'O‘zbekiston'  
7. **kitob\_muallif** jadvalga quyidagi datalarni qo‘shing:  
    1, 1  
    2, 1  
    2, 2  
    3, 3  
    4, 2  
    5, 4  
8. Quyidagi SQL so‘rovlarini yozing:  
   1. Har bir kitob va uning mualliflarini ko‘rsating (JOIN bilan).  
   2. Faqat muallifi mavjud bo‘lgan kitoblarni ko‘rsating.  
   3. Bitta muallifga tegishli barcha kitoblarni ko‘rsating (muallifning ism va familiyasini filtrlang).  
   4. Har bir muallif va u yozgan kitoblar sonini ko‘rsating (GROUP BY bilan).  
   5. 2020 yildan keyin nashr qilingan kitoblarni va ularning mualliflarini ko‘rsating.  
   6. Kitoblarni sahifalar soni bo‘yicha kamayish tartibida va ularning mualliflarini chiqarish.  
   7. Muallifning tug‘ilgan yilini va yozgan kitoblar sonini ko‘rsatish.  
   8. Janri “Texnologiya” bo‘lgan kitoblarni va ularning mualliflarini ko‘rsatish.  
   9. Har bir kitob va uning mualliflarini, agar bir nechta muallif bo‘lsa, ularni vergul bilan ajratilgan holda chiqarish.  
   10. Faqat bir muallifga tegishli kitoblarni chiqarish (ko‘p muallifli kitoblarni chiqarish shart emas). 

