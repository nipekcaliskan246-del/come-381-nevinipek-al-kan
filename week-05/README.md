# Ödev 2: Notlar

## Çalıştırma sırası

    psql -d come381 -f sql/schema.sql
    psql -d come381 -f week-05/constraints.sql
    psql -d come381 -f week-05/violations.sql
    psql -d come381 -f week-05/seed.sql
    psql -d come381 -f week-05/algebra.sql

Windows'ta komutlara `-U postgres` ekledim, veritabanım `opera_db`.

## NULL testi (T27)

`ticket.valid_until` sütununda `CHECK` var ama `NOT NULL` yok. Bu sütuna `NULL` eklediğimde kayıt kabul edildi. Sebep: `CHECK` kuralı yalnızca `false` dönerse reddeder; `NULL` ile karşılaştırma `unknown` döner ve `unknown` kabul edilir. Kuralı zorunlu yapmak istersem sütunu ayrıca `NOT NULL` yapmam gerekir.

## Beklemediğim şey

Sorguları ve açıklama metinlerini PowerShell'e yapıştırınca Türkçe harfler ve σ, π gibi semboller `?` işaretine döndü ve dosyalar bozuldu. Bu metinleri GitHub'ın web arayüzünden yazarak düzelttim. Bundan, dosyaların kodlamasının (UTF-8) kontrol edilmesi gerektiğini öğrendim.
