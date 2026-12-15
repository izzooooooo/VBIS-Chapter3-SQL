# SQL Sorğularının İzahı və Təhlili

### 1. Ən çətin hesab etdiyiniz SQL sorğusu hansı oldu?

Bu tapşırıq çərçivəsində ən çətin hesab etdiyim sorğular **3.15(a)** və **3.28** nömrəli tapşırıqlar oldu. Hər iki sorğu SQL-də **relyasiya bölməsi (relational division)** məntiqini tələb edir: məsələn, 3.15(a)-da `"Brooklyn"` şəhərində yerləşən *hər bir* filialda hesabı olan müştəriləri, 3.28-də isə öz departamentində tədris olunan *bütün* kursları tədris edən müəllimləri tapmaq lazımdır. SQL dilində universal kvantor (`FOR ALL`) birbaşa mövcud olmadığı üçün bu məntiqi ikiqat inkar (`NOT EXISTS`) və çoxluq fərqi (`EXCEPT`) vasitəsilə qurmaq tələb olunur. Yəni "tələb olunan bütün elementlər siyahısından müəllimin/müştərinin malik olduğu elementləri çıxdıqda boş çoxluq qalmalıdır" yanaşmasını tətbiq etmək həm məntiqi düşüncə, həm də korrelyasiyalı alt sorğunun düzgün əlaqələndirilməsi baxımından ən mürəkkəb hissə idi.

---

### 2. Hansı sorğu üçün alt sorğu (subquery) istifadə etdiniz?

Tapşırıqlarda bir neçə fərqli növ alt sorğudan istifadə etdim:

- **Törəmə cədvəl (Derived Table) alt sorğusu — 3.11(d) və 3.27:** 3.11(d) tapşırığında əvvəlcə daxili sorğuda `GROUP BY dept_name` ilə hər departamentin maksimum maaşı hesablanır, xarici sorğuda isə bu nəticə cədvəli üzərindən `MIN(max_salary)` tapılır. Eynilə 3.27-də daxili sorğu tələbənin ən azı 2 dəfə götürdüyü kursları qruplaşdırır, xarici sorğu isə belə fərqli kursların sayının 3-dən böyük və ya bərabər olduğunu yoxlayır.
- **Skalyar alt sorğu (Scalar Subquery) — 3.25 və 3.35:** 3.25-də `"Philosophy"` departamentinin büdcəsi alt sorğu ilə tapılıb digər departamentlərlə müqayisə edilir. 3.35-də isə `WITH sec_enrollment` (CTE) daxilində hesablanan maksimum tələbə sayı `(SELECT MAX(num) FROM sec_enrollment)` alt sorğusu ilə seçilir.
- **Korrelyasiyalı alt sorğu (`NOT EXISTS` / `EXISTS`) — 3.11(b), 3.15(a), 3.28, 3.31, 3.32:** Xarici sorğudakı hər sətir üçün şərtin ödənilməsi daxili sorğuda yoxlanılır.

---

### 3. JOIN istifadə etdiyiniz bir nümunəni izah edin.

**3.24** nömrəli tapşırıqda `"Physics"` departamentindəki bir müəllim tərəfindən məsləhət (`advisor`) verilən `"Accounting"` tələbələrinin ad və ID-sini tapmaq üçün üç cədvəli `JOIN` ilə birləşdirdim:

```sql
SELECT s.ID, s.name
FROM student AS s
JOIN advisor AS a ON s.ID = a.s_ID
JOIN instructor AS i ON a.i_ID = i.ID
WHERE s.dept_name = 'Accounting'
  AND i.dept_name = 'Physics';
```

Burada `student` cədvəli tələbənin `ID` açarı üzrə `advisor` cədvəlinin `s_ID` xarici açarı ilə birləşdirilir ki, hər tələbənin məsləhətçisi müəyyən edilsin. Daha sonra `advisor.i_ID` sütunu `instructor.ID` əsas açarı ilə birləşdirilir ki, həmin müəllimin hansı departamentə aid olduğu öyrənilsin. Nəhayət, `WHERE` bəndi tələbənin departamentini `'Accounting'`, müəllimin departamentini isə `'Physics'` olaraq filtrləyir.

---

### 4. SQL sorğularını yazarkən qarşılaşdığınız bir problemi və onun həllini izah edin.

Sorğuları yazarkən qarşılaşdığım əsas problemlərdən biri **3.31 və 3.32** tapşırıqlarında `NULL` dəyərlərinin və heç dərs deməyən müəllimlərin idarə olunması idi. Əvvəlcə `"A"` qiyməti verməyən müəllimləri tapmaq üçün sadə `ta.grade <> 'A'` şərtindən istifadə etdikdə, müəllim başqa bir tələbəyə `"B"` qiyməti veribsə, lakin başqa tələbəyə `"A"` veribsə, yenə də nəticəyə düşürdü; üstəlik, `grade` sütunu `NULL` olan sətirlər SQL-in üçqiymətli məntiqinə (`UNKNOWN`) görə nəzərə alınmırdı.

Bu problemi həll etmək üçün **3.31**-də `NOT EXISTS` konstruksiyasından istifadə edərək yalnız `ta.grade = 'A'` olan qeydləri istisna etdim (beləliklə, heç dərs deməyən və ya yalnız `NULL` qiyməti olan müəllimlər də düzgün şəkildə daxil edildi). **3.32**-də isə əlavə olaraq `AND EXISTS (... AND ta.grade IS NOT NULL)` şərtini əlavə edərək yalnız ən azı bir dəfə real qiymət vermiş müəllimləri saxladım. Bundan başqa, PostgreSQL-də `FROM (...) AS alias` strukturunda törəmə cədvələ mütləq ləqəb (`AS dept_max`, `AS retaken_courses`) verilməli olduğunu da nəzərə aldım.
