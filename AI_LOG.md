# AI Usage Log

## Assignment 1

AI assistance was used to:
- Understand the assignment requirements.
- Design the Opera Management System database.
- Identify entities and relationships.
- Prepare the Mermaid ER diagram.
- Create the PostgreSQL database schema.
- Review primary keys and foreign keys.

The generated files were reviewed as part of the assignment.

## Ödev 2

**Prompt:** "Opera şemamda opera(opera_id, title, composer), artist(artist_id, full_name) ve opera_cast(opera_id, artist_id) tabloları var. Bütün Verdi operalarında rol alan sanatçıları bulan SQL sorgusu yaz. PostgreSQL'de division operatörü yok."

**Gelen yöntem:** GROUP BY ve HAVING COUNT(DISTINCT opera_id) ile, sadece Verdi operalarını sayan bir sorgu.

**Kendi verimde çalıştırdım:** Sonuç Anna Yilmaz çıktı. Kendi iç içe NOT EXISTS sorgumun (algebra.sql, D6) sonucuyla aynı.

**Yanıltıcı durum:** Aynı sorguyu Verdi filtresi olmadan, sadece COUNT(*) ile yazdım. Bu sürüm yanlış sonuç verdi: Anna Yilmaz (4 operada rol aldığı için, biri Carmen) elendi, Marco Demir (3 operada, ama yalnızca 2'si Verdi) yanlışlıkla geldi. Çünkü Verdi dışı kayıtlar da sayıma girdi. Bu durum seed.sql'deki mevcut verimle ortaya çıktı.

**Doğrulama:** Sonucu elle kontrol ettim. Anna üç Verdi operasının üçünde de var. Marco Rigoletto'da yok.
