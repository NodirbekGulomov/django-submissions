### **Onlayn do‘kon tizimi (do‘kon\_db)**

1. dokon\_db nomli database yarating va unga ulaning  
2. mahsulotlar nomli jadval yarating, unda quyidagi ustunlar bo‘lsin:  
   * id (primary key, auto increment)  
   * nomi (varchar)  
   * kategoriya (varchar)  
   * narx (decimal)  
   * mavjud\_soni (int)  
   * sotilgan\_soni (int)  
   * reyting (decimal)  
   * chegirma (decimal)  
   * yetkazib\_berish\_bepul (boolean)  
3. jadvalga quyidagi ma’lumotlarni qo‘shing:  
   * ('Smartfon A1', 'Elektronika', 1200000, 50, 200, 4.5, 10, true)  
   * ('Noutbuk B2', 'Elektronika', 3500000, 20, 35, 4.7, 15, false)  
   * ('Kiyim C1', 'Moda', 250000, 100, 60, 4.3, 5, true)  
   * ('Krossovka D3', 'Moda', 180000, 80, 40, 4.1, 0, true)  
   * ('Kitob E5', 'Adabiyot', 50000, 200, 150, 4.9, 0, true)  
   * ('Planshet F6', 'Elektronika', 800000, 30, 25, 4.2, 10, false)  
   * ('Sham C7', 'Uy', 15000, 500, 300, 4.0, 0, true)  
   * ('Stol G8', 'Uy', 120000, 40, 15, 3.9, 5, false)  
4. quyidagi so‘rovlarni yozing:  
   * barcha mahsulotlarni chiqarish  
   * faqat nomi, kategoriya va narxini chiqarish  
   * narxi 200000 dan yuqori mahsulotlarni topish  
   * mavjud\_soni 50 dan kam mahsulotlarni chiqarish  
   * reytingi 4 dan yuqori bo‘lgan mahsulotlarni chiqarish  
   * yetkazib\_berish\_bepul true bo‘lgan mahsulotlarni chiqarish  
   * nomi 'K' harfi bilan boshlanadigan mahsulotlarni chiqarish  
   * narx bo‘yicha kamayish tartibida saralash  
   * reyting bo‘yicha o‘sish tartibida saralash  
   * eng yuqori sotilgan 3 ta mahsulotni chiqarish  
   * limit \+ offset ishlatib, 2 ta mahsulotni tashlab keyingi 3 tasini chiqarish  
   * jami mahsulotlar sonini hisoblash  
   * o‘rtacha narx va reytingni hisoblash  
   * eng qimmat va eng arzon mahsulotni topish  
   * jami sotilgan\_soni summasini hisoblash  
   * har bir kategoriya bo‘yicha mahsulotlar sonini chiqarish  
   * har bir kategoriya bo‘yicha o‘rtacha narxni hisoblash  
   * faqat o‘rtacha reytingi 4.5 dan yuqori bo‘lgan kategoriyalarni chiqarish  
   * 1 tadan kam mahsulot bo‘lgan kategoriyalarni chiqarish  
   * mavjud\_soni 20 dan kam bo‘lgan mahsulotlarni 50 ga yangilang  
   * chegirmasi 0 bo‘lgan mahsulotlarga 5% chegirma qo‘shing  
   * reytingi 4 dan past mahsulotlarni o‘chiring  
   * yangi ustun qo‘shing: yetkazib\_berish\_vaqti (varchar)  
   * barcha mahsulotlar uchun yetkazib\_berish\_vaqti ni '3-5 kun' qilib yangilang  
   * sotilgan\_soni 100 dan yuqori bo‘lgan mahsulotlarni alohida chiqarish va ularni “eng ommabop” deb alias bilan nomlang

### **ALTER TABLE bo‘yicha savollar**

1. mahsulotlar jadvaliga yangi ustun qo‘shing: `brend` (varchar), barcha qiymatlarni `'nomalum'` qilib yangilang.  
2. mahsulotlar jadvalidagi `narx` ustunini decimal(10,2) tipiga o‘zgartiring.  
3. mahsulotlar jadvalidagi `kategoriya` ustunini NOT NULL qilib cheklov qo‘shing.  
4. mahsulotlar jadvaliga yangi ustun qo‘shing: `ombor_id` (int) va cheklovni PRIMARY KEY emas, default qiymat 0 qilib belgilang.  
5. mahsulotlar jadvalidagi `sotilgan_soni` ustunini NOT NULL qilib yangilang.  
6. mahsulotlar jadvalidagi `yetkazib_berish_bepul` ustunini default qiymati false qilib o‘zgartiring.  
7. mahsulotlar jadvaliga yangi ustun qo‘shing: `yaratilgan_sana` (date) va default qiymatini `CURRENT_DATE` qilib belgilang.  
8. mahsulotlar jadvalidan `chegirma` ustunini o‘chiring.  
9. mahsulotlar jadvalidagi `nomi` ustuniga UNIQUE cheklov qo‘shing, shunda bir xil nomdagi mahsulot bo‘lmasin.  
10. mahsulotlar jadvalidagi `reyting` ustuniga CHECK qo‘shing, shunda qiymat faqat 0 dan 5 gacha bo‘lsin.

