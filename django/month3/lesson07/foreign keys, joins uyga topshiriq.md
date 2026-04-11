---

1. **kino\_db** nomli database yarating va unga **kino** va **rejissyorlar** nomli ikkita jadval yarating.  
   * **rejissyorlar** jadval ustunlari:  
     * id SERIAL PRIMARY KEY  
     * ism VARCHAR(50)  
     * familiya VARCHAR(50)  
   * **kino** jadval ustunlari:  
     * id SERIAL PRIMARY KEY  
     * nomi VARCHAR(100)  
     * yil INT  
     * rejissyor\_id INT FOREIGN KEY REFERENCES rejissyorlar(id)  
2. **rejissyorlar** jadvalga quyidagi datalarni qo‘shing:  
   * (1, 'Steven', 'Spielberg')  
   * (2, 'Christopher', 'Nolan')  
   * (3, 'Martin', 'Scorsese')  
3. **kino** jadvalga quyidagi datalarni qo‘shing:  
   * (1, 'Jurassic Park', 1993, 1\)  
   * (2, 'Inception', 2010, 2\)  
   * (3, 'Shutter Island', 2010, 3\)  
   * (4, 'E.T.', 1982, 1\)  
   * (5, 'Interstellar', 2014, 2\)  
4. Kino nomi bilan rejissyor ism-familiyasi va nashr yilini chiqaruvchi SQL so‘rov yozing.  
5. 2010 yilda chiqarilgan barcha kinolar va ularning rejissorlarini chiqaruvchi SQL so‘rov yozing.  
6. LEFT JOIN yordamida barcha rejissyorlar va ularning kinolarini chiqaruvchi, agar rejissyor kino qilmagan bo‘lsa, NULL chiqadigan so‘rov yozing.  
7. INNER JOIN yordamida faqat kino qilgan rejissyorlar va ularning kinolarini chiqaruvchi so‘rov yozing.  
8. Kino nomida 'In' harfi bor kinolar va ularning rejissorlarini chiqaruvchi SQL so‘rov yozing.  
9. Kino jadvalidan faqat 1980 yildan oldin chiqarilgan kinolarni va ularning rejissorlarini chiqaruvchi so‘rov yozing.  
10. Kino va rejissyorlarni INNER JOIN yordamida chiqaruvchi, kino nomi bo‘yicha alfabet tartibida bo‘lsin.  
11. Kino va rejissyorlarni INNER JOIN yordamida chiqaruvchi, yil bo‘yicha kamayish tartibida bo‘lsin.  
12. Rejissyor ismiga ko‘ra 'S' harfi bilan boshlovchi rejissorlar va ularning kinolarini chiqaruvchi so‘rov yozing.  
13. LEFT JOIN yordamida barcha rejissyorlar va ularning kinolarini chiqaruvchi, agar rejissyor kino qilmagan bo‘lsa, "Kinolar mavjud emas" matnini ko‘rsatadigan so‘rov yozing.  
14. Kino jadvalidan faqat 2 ta so‘nggi yil kinolarini LIMIT yordamida chiqaruvchi SQL so‘rov yozing.  
15. Kino va rejissyorlarni INNER JOIN yordamida chiqaruvchi, faqat 2000 yildan keyin chiqarilgan kinolarni filtrlaydigan so‘rov yozing.  
16. Kino jadvalidan faqat Christopher Nolan kinolarini va ularning yilini chiqaruvchi so‘rov yozing.  
17. Kino jadvalidan faqat Steven Spielberg kinolarini chiqaruvchi so‘rov yozing.  
18. Kino va rejissyorlarni INNER JOIN yordamida chiqaruvchi, faqat 2010 yildagi kinolarni ko‘rsatadigan so‘rov yozing.  
19. Kino jadvalidan barcha kinolar va ularning rejissorlarini chiqaruvchi, lekin faqat Interstellar va Inception kinolarini filtrlaydigan so‘rov yozing.  
20. Kino va rejissyorlarni INNER JOIN yordamida chiqaruvchi, faqat Martin Scorsese kinolarini ko‘rsatadigan so‘rov yozing.  
21. Kino va rejissyorlarni INNER JOIN yordamida chiqaruvchi, kino nomi E.T. yoki Jurassic Park bo‘lganlarni filtrlaydigan so‘rov yozing.  
22. LEFT JOIN yordamida barcha rejissyorlar va ularning kinolarini chiqaruvchi, agar rejissyor kino qilmagan bo‘lsa, NULL chiqsin.  
23. Kino jadvalidan faqat 2010 yildan keyin chiqarilgan kinolar va ularning rejissorlarini chiqaruvchi so‘rov yozing.  
24. Kino va rejissyorlarni INNER JOIN yordamida chiqaruvchi, kino nomi 'Island' bo‘lganlarni filtrlaydigan so‘rov yozing.  
25. Kino va rejissyorlarni INNER JOIN yordamida chiqaruvchi, faqat 1980–2000 yillarda chiqarilgan kinolarni filtrlaydigan so‘rov yozing. 

