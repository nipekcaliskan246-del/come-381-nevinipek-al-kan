
# Opera Management System - ER Diagram

```mermaid
erDiagram
    OPERA ||--o{ PERFORMANCE : has
    OPERA ||--o{ OPERA_CAST : includes
    ARTIST ||--o{ OPERA_CAST : participates
    PERFORMANCE ||--o{ TICKET : contains
    CUSTOMER ||--o{ TICKET : purchases

    OPERA {
        int opera_id PK
        varchar title
        varchar composer
        int duration_minutes
        date premiere_date
    }

    ARTIST {
        int artist_id PK
        varchar full_name
        varchar role
        date birth_date
    }

    OPERA_CAST {
        int opera_id PK, FK
        int artist_id PK, FK
    }

    PERFORMANCE {
        int performance_id PK
        int opera_id FK
        date performance_date
        time performance_time
        varchar venue
    }

    CUSTOMER {
        int customer_id PK
        varchar full_name
        varchar email
        varchar phone
    }

    TICKET {
        int ticket_id PK
        int performance_id FK
        int customer_id FK
        varchar seat_number
        numeric ticket_price
        date purchase_date
    }
```
