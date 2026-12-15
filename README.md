# VBIS-Chapter3-SQL

**Ad Soyad:** İzzət Qasımov  
**Qrup:** KOM24B  
**Tapşırıq:** Chapter 3 Practice Assignment — SQL Sorğuları və GitHub Portfoliosu  

---

## Məqsəd

Bu laboratoriya işi çərçivəsində PostgreSQL mühitində SQL sorğularının yazılması, aqreqat funksiyaların (`MAX`, `MIN`, `SUM`, `COUNT`), alt sorğuların (subqueries), `JOIN` əməliyyatlarının və relyasiya bölməsi (relational division) məntiqinin tətbiqi, eləcə də layihənin GitHub üzərində səliqəli sənədləşdirilməsi həyata keçirilmişdir.

---

## Repository Strukturu

```text
VBIS-Chapter3-SQL/
├── README.md
├── mandatory_queries.sql
├── additional_queries.sql
├── explanation.md
└── screenshots/
```

---

## Həll Edilən Tapşırıqların Siyahısı

### Məcburi Tapşırıqlar (`mandatory_queries.sql`)
- **3.11 (a)** — Ən azı bir `"Comp. Sci."` kursu almış tələbələrin ID və adının təkrarsız tapılması.
- **3.11 (b)** — 2017-ci ildən əvvəl təklif olunan heç bir kursu almayan tələbələrin ID və adının tapılması.
- **3.11 (c)** — Hər bir departament üzrə müəllimlərin maksimum maaşının hesablanması.
- **3.11 (d)** — Departamentlər üzrə maksimum maaşlar arasında ən aşağı olanının tapılması.
- **3.15 (a)** — `"Brooklyn"` şəhərində yerləşən hər bir filialda hesabı olan müştərilərin tapılması.
- **3.15 (b)** — Bankdakı bütün kredit məbləğlərinin ümumi cəminin hesablanması.
- **3.15 (c)** — `"Brooklyn"` şəhərində yerləşən ən azı bir filialdan daha çox aktivi olan filialların adlarının tapılması.
- **3.24** — `"Physics"` departamentindəki müəllim tərəfindən məsləhət (`advisor`) verilən `"Accounting"` tələbələrinin ID və adının tapılması.
- **3.25** — Büdcəsi `"Philosophy"` departamentinin büdcəsindən yüksək olan departamentlərin adlarının əlifba sırası ilə tapılması.

### Əlavə Tapşırıqlar (`additional_queries.sql`)
- **3.26** — Bir kursu ən azı 3 dəfə götürən tələbələrin `course_id` və `ID` cütlərinin `course_id` sırası ilə göstərilməsi.
- **3.27** — Ən azı 3 fərqli kursu ən azı 1 dəfə təkrarən götürən (2+ dəfə keçən) tələbələrin ID-lərinin tapılması.
- **3.28** — Öz departamentində tədris olunan bütün kursları tədris edən müəllimlərin ID və adlarının ada görə sıralanmış şəkildə tapılması.
- **3.31** — Tədris etdiyi heç bir kursda heç vaxt `"A"` qiyməti verməyən müəllimlərin ID və adının tapılması (kurs tədris etməyənlər daxil).
- **3.32** — Tədris etdiyi heç bir kursda `"A"` qiyməti verməyən, lakin ən azı bir qeyri-null qiymət vermiş müəllimlərin tapılması.
- **3.33** — Saat 12:00 və ya daha gec bitən ən azı bir bölməsi olan `"Comp. Sci."` kurslarının ID və adının təkrarsız tapılması.
- **3.34** — Hər bölmədəki tələbələrin sayının `course_id, sec_id, year, semester, num` sırası ilə göstərilməsi.
- **3.35** — Maksimum qeydiyyatı olan bölmə/bölmələrin `WITH` konstruksiyası ilə tapılması.

---

## PostgreSQL-də İcra Qaydası

1. PostgreSQL verilənlər bazasında (`psql` və ya `pgAdmin`) Universitet və Bank sxemlərini (cədvəllər və nümunə məlumatlar) yaradın.
2. Məcburi sorğuları icra etmək üçün `mandatory_queries.sql` faylını işə salın.
3. Əlavə sorğuları icra etmək üçün `additional_queries.sql` faylını işə salın.
4. Sorğuların icra nəticələrinin ekran görüntüləri `screenshots/` qovluğunda saxlanılır.
