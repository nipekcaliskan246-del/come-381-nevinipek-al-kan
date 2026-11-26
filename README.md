# Opera Management System

This project is a database system for managing an opera organization.

It stores opera works, artists, performances, customers and tickets.

The many-to-many relationship between operas and artists is implemented using an intermediate table named `opera_cast`.

## Veri Modeli

### 2.1 Güncel ERD

```mermaid
erDiagram
    OPERA ||--o{ PERFORMANCE : "sahnelenir"
    OPERA ||--o{ OPERA_CAST : "kadroya girer"
    ARTIST ||--o{ OPERA_CAST : "rol alır"
    PERFORMANCE ||--o{ TICKET : "bilet satılır"
    CUSTOMER ||--o{ TICKET : "satın alır"

    OPERA {
        INTEGER opera_id PK
        VARCHAR(150) title
        VARCHAR(150) composer
        INTEGER duration_minutes
        DATE premiere_date
    }
    ARTIST {
        INTEGER artist_id PK
        VARCHAR(150) full_name
        VARCHAR(100) role
        DATE birth_date
    }
    OPERA_CAST {
        INTEGER opera_id PK, FK
        INTEGER artist_id PK, FK
    }
    PERFORMANCE {
        INTEGER performance_id PK
        INTEGER opera_id FK
        DATE performance_date
        TIME performance_time
        VARCHAR(150) venue
    }
    CUSTOMER {
        INTEGER customer_id PK
        VARCHAR(150) full_name
        VARCHAR(150) email UK
        VARCHAR(30) phone
    }
    TICKET {
        INTEGER ticket_id PK
        INTEGER performance_id FK
        INTEGER customer_id FK
        VARCHAR(20) seat_number
        NUMERIC(10,2) ticket_price
        DATE purchase_date
        DATE valid_until
    }
```

İlişkiler (alt tablodaki yabancı anahtarlar NOT NULL olduğu için alt taraf "zorunlu"):

- Bir opera, sıfır veya çok temsile sahiptir; bir temsil, tam olarak bir operaya aittir (1-N).
- Bir opera, sıfır veya çok kadro kaydına sahiptir; bir sanatçı da sıfır veya çok kadro kaydına sahiptir. Opera ile sanatçı arasındaki ilişki M-N'dir ve `opera_cast` ara tablosuyla kurulmuştur.
- Bir temsil, sıfır veya çok bilete sahiptir; bir bilet, tam olarak bir temsile aittir (1-N).
- Bir müşteri, sıfır veya çok bilet satın alabilir; bir bilet, tam olarak bir müşteriye aittir (1-N).

### 2.2 Normalizasyon notu

| Tablo | Neden ayrıldı / hangi sütun hangisini belirliyor | Form |
|---|---|---|
| opera | `opera_id` başlığı, bestecisi, süreyi belirler; bu bilgiler her temsilde tekrar yazılmasın diye ayrıldı | 3NF |
| artist | `artist_id` adı, rolü, doğum tarihini belirler | 3NF |
| opera_cast | Opera-sanatçı M-N ilişkisi; iki tabloyu tek hücrede listelememek için ara tablo | 2NF |
| performance | `performance_id` operayı, tarihi, saati, mekanı belirler; operanın bilgileri burada tekrar edilmez | 3NF |
| customer | `customer_id` adı, e-postayı, telefonu belirler | 3NF |
| ticket | `ticket_id` temsili, müşteriyi, koltuğu, fiyatı belirler | 3NF |

- **1NF örneği:** Bir operanın sanatçılarını `opera` tablosunda "Anna, Marco" diye tek hücreye yazmadık. Her kadro ilişkisi `opera_cast` tablosunda ayrı bir satırdır, her hücrede tek değer var.
- **2NF örneği:** `opera_cast` tablosunun anahtarı iki sütun (`opera_id`, `artist_id`). Buraya `role` koysaydık sadece `artist_id`'ye bağlı olurdu (kısmi bağımlılık). Bu yüzden `role` `artist` tablosunda duruyor.
- **3NF örneği:** `ticket` tablosunda müşterinin adını veya e-postasını tutmuyoruz, çünkü `customer_id` zaten bunları belirliyor (geçişli bağımlılık). Aynı şekilde `performance` tablosunda operanın adı yok.

### 2.3 İki JOIN sorusu

**Soru 1:** Hangi müşteri hangi operanın hangi temsiline bilet almış?
- Birleşme: `ticket.customer_id = customer.customer_id`, `ticket.performance_id = performance.performance_id`, `performance.opera_id = opera.opera_id`
- Tür: INNER JOIN. Çünkü sadece bileti olan müşteriler ve temsiller işimize yarıyor, eşleşmeyen satırlar sonuca girmemeli.

**Soru 2:** Hiç bilet satılmamış temsiller hangileri?
- Birleşme: `performance.performance_id = ticket.performance_id`, sonra `WHERE ticket.ticket_id IS NULL`
- Tür: LEFT JOIN (`performance` solda). Çünkü bileti olmayan temsiller de sonuçta görünmeli; INNER JOIN kullansaydık tam aradığımız satırlar kaybolurdu.
