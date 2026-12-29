# Solution: SQL Normalization, DDL & Aggregation

Scripts (run in this order on MySQL):

| File | Content |
|---|---|
| `exercise1_blog.sql` | Exercise 1: blog schema (DDL + sample data) |
| `exercise2_airline.sql` | Exercise 2: airline schema (DDL + sample data) |
| `exercise3_queries.sql` | Exercise 3: the 9 queries |

## Exercise 1: Blog

**Redundancy:** the author name is repeated on every post.
**Result (3NF):** `authors` (one row per author) and `posts` (one row per post, linked to its author).

```mermaid
erDiagram
    authors ||--o{ posts : writes
    authors {
        int id PK
        varchar name UK
    }
    posts {
        int id PK
        int author_id FK
        varchar title
        int word_count
        int views
    }
```

## Exercise 2: Airline

**Functional dependencies:**
- customer name -> status, total mileage
- flight number -> aircraft, flight mileage
- aircraft name -> total seats

Each raw row is one booking, and the same customer can book the same flight more than once, so `bookings` has its own `id`. The repeated rows in the raw table become separate booking rows.

```mermaid
erDiagram
    customers ||--o{ bookings : makes
    flights ||--o{ bookings : "is booked in"
    aircrafts ||--o{ flights : flies
    customers {
        int id PK
        varchar name UK
        varchar status
        int total_mileage
    }
    aircrafts {
        int id PK
        varchar name UK
        int total_seats
    }
    flights {
        varchar flight_number PK
        int aircraft_id FK
        int mileage
    }
    bookings {
        int id PK
        int customer_id FK
        varchar flight_number FK
    }
```

## Extra challenge

- **Constraints:** `NOT NULL` on required columns, `UNIQUE` on names, and `CHECK` for positive numbers and the allowed customer statuses (`None`, `Silver`, `Gold`).
- **Indexes:** `customers(status)` for the `GROUP BY status` queries and `flights(mileage)` for the `BETWEEN` filter. Foreign key columns are indexed automatically by MySQL.
- **ERD diagrams:** shown above (Mermaid, rendered by GitHub).
