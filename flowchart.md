# Flowchart & ERD — Database Marketplace

Diagram relasi antar tabel pada skema database marketplace berbasis Oracle SQL.

## Entity Relationship Diagram (ERD)

```mermaid
erDiagram

    roles {
        NUMBER id PK
        VARCHAR2 name
    }

    users {
        NUMBER id PK
        VARCHAR2 username
        VARCHAR2 email
        VARCHAR2 password_hash
        VARCHAR2 first_name
        VARCHAR2 last_name
        VARCHAR2 phone_number
        TIMESTAMP created_at
    }

    user_roles {
        NUMBER user_id FK
        NUMBER role_id FK
    }

    categories {
        NUMBER id PK
        VARCHAR2 name
        VARCHAR2 description
    }

    products {
        NUMBER id PK
        NUMBER category_id FK
        NUMBER vendor_id FK
        VARCHAR2 name
        VARCHAR2 description
        VARCHAR2 sku
        NUMBER price
        NUMBER stock_quantity
        TIMESTAMP created_at
    }

    wishlists {
        NUMBER id PK
        NUMBER user_id FK
        TIMESTAMP created_at
    }

    wishlist_items {
        NUMBER id PK
        NUMBER wishlist_id FK
        NUMBER product_id FK
    }

    addresses {
        NUMBER id PK
        NUMBER user_id FK
        VARCHAR2 address_line1
        VARCHAR2 city
        VARCHAR2 state
        VARCHAR2 postal_code
        NUMBER is_default
    }

    carts {
        NUMBER id PK
        NUMBER user_id FK
        TIMESTAMP created_at
    }

    cart_items {
        NUMBER id PK
        NUMBER cart_id FK
        NUMBER product_id FK
        NUMBER quantity
    }

    orders {
        NUMBER id PK
        NUMBER customer_id FK
        NUMBER total_amount
        VARCHAR2 status
        TIMESTAMP created_at
    }

    order_items {
        NUMBER id PK
        NUMBER order_id FK
        NUMBER product_id FK
        NUMBER quantity
        NUMBER price_at_time
    }

    payments {
        NUMBER id PK
        NUMBER order_id FK
        VARCHAR2 payment_method
        NUMBER amount
        VARCHAR2 status
        TIMESTAMP payment_date
    }

    shipping {
        NUMBER order_id PK
        NUMBER address_id FK
        VARCHAR2 shipping_method
        VARCHAR2 tracking_number
        VARCHAR2 status
        DATE estimated_delivery
    }

    reviews {
        NUMBER id PK
        NUMBER product_id FK
        NUMBER user_id FK
        NUMBER rating
        VARCHAR2 comment
        TIMESTAMP created_at
    }

    products_backup {
        NUMBER backup_id PK
        NUMBER product_id
        VARCHAR2 name
        NUMBER old_price
        NUMBER old_stock
        VARCHAR2 action_type
        TIMESTAMP backup_date
        VARCHAR2 action_by_user
    }

    orders_backup {
        NUMBER backup_id PK
        NUMBER order_id
        VARCHAR2 old_status
        VARCHAR2 action_type
        TIMESTAMP backup_date
        VARCHAR2 action_by_user
    }

    users_backup {
        NUMBER backup_id PK
        NUMBER user_id
        VARCHAR2 username
        VARCHAR2 email
        VARCHAR2 action_type
        TIMESTAMP backup_date
        VARCHAR2 action_by_user
    }

    users         ||--o{ user_roles      : "memiliki"
    roles         ||--o{ user_roles      : "diberikan ke"
    categories    ||--o{ products        : "mengklasifikasi"
    users         ||--o{ products        : "dijual oleh vendor"
    users         ||--o| wishlists       : "memiliki"
    wishlists     ||--o{ wishlist_items  : "berisi"
    products      ||--o{ wishlist_items  : "masuk ke"
    users         ||--o| carts           : "memiliki"
    carts         ||--o{ cart_items      : "berisi"
    products      ||--o{ cart_items      : "ditambahkan ke"
    users         ||--o{ addresses       : "mendaftarkan"
    users         ||--o{ orders          : "membuat"
    orders        ||--o{ order_items     : "terdiri dari"
    products      ||--o{ order_items     : "termasuk dalam"
    orders        ||--|| payments        : "dibayar melalui"
    orders        ||--o| shipping        : "dikirim via"
    addresses     ||--o{ shipping        : "dituju ke"
    products      ||--o{ reviews         : "diulas"
    users         ||--o{ reviews         : "memberi ulasan"
    products      ||--o{ products_backup : "dicatat audit"
    orders        ||--o{ orders_backup   : "dicatat audit"
    users         ||--o{ users_backup    : "dicatat audit"
```

---

## Kelompok Tabel Berdasarkan Domain

```mermaid
flowchart TD
    subgraph AKSES["🔐 Profil dan Keamanan"]
        roles
        users
        user_roles
    end

    subgraph KATALOG["🛍️ Katalog Produk"]
        categories
        products
    end

    subgraph BELANJA["🛒 Aktivitas Belanja"]
        wishlists
        wishlist_items
        carts
        cart_items
    end

    subgraph TRANSAKSI["💳 Transaksi dan Logistik"]
        addresses
        orders
        order_items
        payments
        shipping
    end

    subgraph ULASAN["⭐ Ulasan"]
        reviews
    end

    subgraph AUDIT["📋 Audit CCTV"]
        products_backup
        orders_backup
        users_backup
    end

    AKSES -->|vendor_id| KATALOG
    AKSES -->|user_id| BELANJA
    AKSES -->|customer_id| TRANSAKSI
    AKSES -->|user_id| ULASAN
    KATALOG -->|product_id| BELANJA
    KATALOG -->|product_id| TRANSAKSI
    KATALOG -->|product_id| ULASAN
    BELANJA -->|checkout| TRANSAKSI
    TRANSAKSI -->|trigger| AUDIT
    KATALOG -->|trigger| AUDIT
    AKSES -->|trigger| AUDIT
```

---

## Alur Transaksi Customer

```mermaid
flowchart LR
    A(["👤 Customer Login"]) --> B["Lihat Produk"]
    B --> C{"Tambah ke?"}
    C -->|Wishlist| D[("💛 Wishlist")]
    C -->|Keranjang| E[("🛒 Cart")]
    E --> F["Checkout"]
    F --> G["Buat Order"]
    G --> H["Pembayaran"]
    H --> I{Status Bayar}
    I -->|completed| J["Pengiriman"]
    I -->|pending| H
    I -->|failed| K(["❌ Order Dibatalkan"])
    J --> L(["✅ Delivered"])
    L --> M["Beri Ulasan ⭐"]
    G -->|trigger| N[("📋 orders_backup")]
```
