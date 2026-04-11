## **Shorthand if mashqlari**

1️⃣ **Musbat yoki manfiy emasmi?**  
 Foydalanuvchi son kiritadi.  
 Agar son 0 ga teng bo‘lsa `"Nol"`, musbat bo‘lsa `"Musbat"`, aks holda `"Manfiy"` chiqaring.

2️⃣ **Katta yoshni aniqlash**  
 Foydalanuvchi yoshini kiritadi.  
 Agar yoshi 21 yoki undan katta bo‘lsa `"Voyaga yetgan"`, aks holda `"Voyaga yetmagan"` chiqaring.

3️⃣ **Ikki sonni solishtirish**  
 Ikki son a va b berilgan.  
 Agar a kichik bo‘lsa `"a kichik"`, aks holda `"b kichik"` chiqaring.

4️⃣ **Bahoni aniqlash**  
 Foydalanuvchi baho kiritadi (0–100).  
 Agar baho 80 dan katta bo‘lsa `"A’lo"`, 60–80 orasida bo‘lsa `"O‘rta"`, aks holda `"Qoniqarsiz"` chiqaring.

5️⃣ **Juft yoki toqlikni tekshirish**  
 Foydalanuvchi son kiritadi.  
 Agar son 5 ga bo‘linadigan bo‘lsa `"5 ga bo‘linadi"`, aks holda `"Bo‘linmaydi"` chiqaring.

6️⃣ **Haroratni ta’riflash**  
 Foydalanuvchi harorat kiritadi.  
 Agar harorat 30 dan katta bo‘lsa `"Issiq"`, 10–30 orasida bo‘lsa `"Iliq"`, 0–10 orasida bo‘lsa `"Sovuq"`, 0 dan past bo‘lsa `"Juda sovuq"` chiqaring.

7️⃣ **Ism bilan salomlashish**  
 Foydalanuvchi ism kiritadi.  
 Agar ism `"Ali"` yoki `"Vali"` bo‘lsa `"Salom, ustoz!"`, aks holda `"Salom, foydalanuvchi!"` chiqaring.

---

## **List comprehension mashqlari**

1️⃣ **Oddiy sonlar ro‘yxati**

* 1 dan 15 gacha sonlardan iborat ro‘yxat yarating.

* 0 dan 10 gacha bo‘lgan sonlarning kubi (cube) ro‘yxatini yarating.

2️⃣ **Ro‘yxat ichidagi yangi ro‘yxat**

* nums \= \[2, 4, 6, 8, 10\]  
   Shu ro‘yxatdagi har bir sonni 3 ga ko‘paytirib yangi ro‘yxat hosil qiling.

* nums \= \[1, 3, 5, 7\]  
   Shu ro‘yxatdagi har bir sonning kvadrat ildizini (√) olgan ro‘yxat yarating (math.sqrt funksiyasidan foydalaning).

3️⃣ **Matn bilan ishlash**

* names \= \["ali", "vali", "hasan", "umid"\]  
   Har bir ismning birinchi harfini katta harfga o‘tkazib yangi ro‘yxat yarating.

* words \= \["olma", "banan", "anor", "uzum", "nok"\]  
   Har bir so‘zning oxirgi harfini saqlovchi ro‘yxat yarating.

4️⃣ **Shart bilan ishlash**

* nums \= \[5, 12, 7, 20, 3\]  
   Faqat 10 dan katta sonlardan iborat yangi ro‘yxat yarating.

* nums \= \[11, 22, 33, 44, 55\]  
   Faqat 3 ga bo‘linadigan sonlarni ajratib oling.

5️⃣ **Matn \+ shart**

* words \= \["olma", "banan", "anor", "uzum", "nok"\]  
   Faqat `"n"` harfi mavjud so‘zlardan iborat ro‘yxat yarating.

* words \= \["kitob", "qalam", "daftar", "ruchka"\]  
   Harflari 5 dan ortiq bo‘lgan so‘zlar ro‘yxatini yarating.

6️⃣ **Amaliy mashqlar**

* 1 dan 12 gacha bo‘lgan sonlar uchun quyidagicha ro‘yxat yarating:  
   `["1-son", "2-son", "3-son", ...]`

* grades \= \[45, 67, 90, 32, 76, 55\]  
   60 dan katta baholarga ega sonlarni ajratib oling.

7️⃣ **Fikrlash talab qiladigan mashqlar**

* nums \= \[-5, 0, 7, \-3, 8\]  
   Faqat musbat sonlardan iborat yangi ro‘yxat yarating.

* words \= \["cat", "dog", "elephant", "sun", "car"\]  
   Faqat 3 harfli so‘zlarni ajratib oling.

8️⃣ **List comprehension bilan konvertatsiya**

Oddiy for sikl:

 `result = []`  
`for i in range(1, 6):`  
    `result.append(i * 5)`

*  Uni list comprehension bilan yozing.

Oddiy for \+ if sikl:

 `result = []`  
`for name in ["ali", "vali", "hasan", "umid"]:`  
    `if len(name) <= 4:`  
        `result.append(name)`

*  Uni list comprehension bilan yozing.

