1. `kutubxona` nomli database yarating va unga ulaning.

2. Shu databaseda `kitoblar` nomli table yarating. Quyidagi ustunlar bo‘lsin:

* `id` – butun son (`SERIAL`), primary key

* `nomi` – matn (`VARCHAR(100)`), bo‘sh bo‘lishi mumkin emas (`NOT NULL`)

* `muallif` – matn (`VARCHAR(100)`), bo‘sh bo‘lishi mumkin emas (`NOT NULL`)

* `narx` – o‘nlik son (`NUMERIC(8,2)`), 0 dan katta bo‘lishi kerak (`CHECK (narx > 0)`)

* `sahifa_soni` – butun son (`INTEGER`), 0 dan katta (`CHECK (sahifa_soni > 0)`)

* `til` – matn (`VARCHAR(30)`), default qiymati `'uzbek'` (`DEFAULT`)

* `isbn` – matn (`VARCHAR(20)`), yagona bo‘lishi kerak (`UNIQUE`)

* `nashr_yili` – butun son (`INTEGER`), 1900 dan katta bo‘lishi kerak (`CHECK (nashr_yili > 1900)`)

* `mavjud` – mantiqiy (`BOOLEAN`), default `true`

3. `kitoblar` tablega kamida 5 ta kitob qo‘shing. Namuna:

* "O‘tkan kunlar", Abdulla Qodiriy, 45000, 320, uzbek, ISBN001, 1926

* "Atomic Habits", James Clear, 120000, 280, english, ISBN002, 2018

* "Clean Code", Robert Martin, 150000, 450, english, ISBN003, 2008

* "Alchemist", Paulo Coelho, 90000, 200, english, ISBN004, 1988

* "Python Crash Course", Eric Matthes, 180000, 500, english, ISBN005, 2019

4. `til` ustuni ko‘rsatilmagan holda yangi kitob qo‘shing va default qiymat ishlashini tekshiring.

5. `narx` 0 yoki manfiy bo‘lgan kitob qo‘shishga harakat qiling. Nima bo‘lishini kuzating.

6. Bir xil `isbn` bilan ikkita kitob qo‘shishga harakat qiling. Natijani tushuntiring.

7. `nomi` bo‘sh (`NULL`) bo‘lgan kitob qo‘shishga harakat qiling.

8. `kitoblar` jadvalidagi barcha ma’lumotlarni chiqaring.

9. Faqat `nomi` va `narx` ustunlarini chiqaring.

10. Narxi 100000 dan katta bo‘lgan kitoblarni chiqaring.

11. Sahifa soni 300 dan kam bo‘lgan kitoblarni chiqaring.

12. `til` \= 'english' bo‘lgan kitoblarni chiqaring.

13. `mavjud` \= true bo‘lgan kitoblarni chiqaring.

14. Narxi 100000 dan katta va sahifa\_soni 300 dan katta bo‘lgan kitoblarni chiqaring.

15. `Atomic Habits` kitobining narxini 130000 ga o‘zgartiring.

16. `mavjud` qiymatini barcha kitoblar uchun `false` ga o‘zgartiring.

17. `nashr_yili` 2010 dan kichik bo‘lgan kitoblarni o‘chiring.

18. Nomida `"Code"` so‘zi bor kitoblarni toping.

19. `narx` bo‘yicha o‘sish tartibida saralang (`ORDER BY`).

20. `narx` bo‘yicha kamayish tartibida saralang.

21. Eng qimmat 3 ta kitobni chiqaring (`LIMIT`).

22. Eng arzon 2 ta kitobni chiqaring.

23. `narx` 80000 va 150000 oralig‘ida bo‘lgan kitoblarni chiqaring.

24. `mavjud = false` bo‘lgan barcha kitoblarni yana `true` ga qaytaring.

25. `til = 'uzbek'` bo‘lgan kitoblarning narxini 10% ga oshiring.

26. `nashr_yili` 2000 dan oldin bo‘lgan kitoblarning `mavjud` qiymatini `false` ga o‘zgartiring.

27. Nomida `"Python"` so‘zi bor kitoblarning narxini 20% ga kamaytiring.

28. `sahifa_soni` 400 dan katta bo‘lgan kitoblarning narxini 5000 ga oshiring.

29. Faqat bitta kitobni (masalan `id = 1`) topib, uning `nomi` va `narx`ini yangilang.

30. `isbn = 'ISBN003'` bo‘lgan kitobning `muallif`ini o‘zgartiring.

31. `til = 'english'` va `narx > 100000` bo‘lgan kitoblarning `mavjud` qiymatini `false` qiling.

32. `sahifa_soni` 200 dan kichik bo‘lgan kitoblarning narxini 2 baravar oshiring.

33. Barcha kitoblar uchun `nashr_yili` ga 1 qo‘shing (simulyatsiya sifatida).

---

### **DELETE mashqlari**

36. `mavjud = false` bo‘lgan barcha kitoblarni o‘chiring.

37. `narx` 50000 dan kichik bo‘lgan kitoblarni o‘chiring.

38. `til = 'english'` bo‘lgan kitoblarni o‘chiring.

39. Nomida `"Alchemist"` bor kitobni o‘chiring.

40. `sahifa_soni` 100 dan kichik bo‘lgan kitoblarni o‘chiring.

41. Faqat bitta kitobni (`id` orqali) o‘chiring.

42. `nashr_yili` 2015 dan keyin bo‘lgan kitoblarni o‘chiring.

---

### **Real-life thinking (aralash UPDATE \+ DELETE)** 

43. `til = 'uzbek'` bo‘lgan kitoblarni `mavjud = true` qiling, qolganlarini `false` qiling.

44. `sahifa_soni` 300 dan katta kitoblarni 2 guruhga ajrating:  
45. `isbn` qiymati `'ISBN001'` bo‘lgan kitobni toping va o‘chiring.

