# Database Schema untuk E-Commerce

Berikut adalah rancangan lengkap database relasional (seperti MySQL/PostgreSQL) untuk sistem E-Commerce.

## 1. Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    USERS ||--o{ USER_ROLES : has
    ROLES ||--o{ USER_ROLES : assigned_to
    ROLES ||--o{ ROLE_PERMISSIONS : has
    PERMISSIONS ||--o{ ROLE_PERMISSIONS : assigned_to
    USERS ||--o{ PRODUCTS : sells
    USERS ||--o{ ORDERS : places
    USERS ||--o{ REVIEWS : writes
    USERS ||--o{ CARTS : owns
    USERS ||--o{ ADDRESSES : has
    PRODUCTS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ CART_ITEMS : contains
    PRODUCTS ||--o{ REVIEWS : receives
    CATEGORIES ||--o{ PRODUCTS : categorizes
    ORDERS ||--|{ ORDER_ITEMS : includes
    ORDERS ||--o| PAYMENTS : has
    ORDERS ||--o| SHIPPING : has
    CARTS ||--|{ CART_ITEMS : includes

    USERS {
        int id PK
        string username
        string email
        string password_hash
        string first_name
        string last_name
        string phone_number
        datetime created_at
    }

    ROLES {
        int id PK
        string name
        string description
    }

    PERMISSIONS {
        int id PK
        string name
        string description
    }

    USER_ROLES {
        int user_id PK,FK
        int role_id PK,FK
    }

    ROLE_PERMISSIONS {
        int role_id PK,FK
        int permission_id PK,FK
    }

    ADDRESSES {
        int id PK
        int user_id FK
        string address_line1
        string address_line2
        string city
        string state
        string postal_code
        string country
        boolean is_default
    }

    CATEGORIES {
        int id PK
        string name
        string description
        int parent_id FK
    }

    PRODUCTS {
        int id PK
        int vendor_id FK
        int category_id FK
        string name
        text description
        decimal price
        int stock_quantity
        string sku
        string image_url
        datetime created_at
    }

    CARTS {
        int id PK
        int user_id FK
        datetime created_at
    }

    CART_ITEMS {
        int id PK
        int cart_id FK
        int product_id FK
        int quantity
    }

    ORDERS {
        int id PK
        int user_id FK
        decimal total_amount
        string status
        datetime created_at
    }

    ORDER_ITEMS {
        int id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal price_at_time
    }

    PAYMENTS {
        int id PK
        int order_id FK
        string payment_method
        decimal amount
        string status
        datetime payment_date
    }

    SHIPPING {
        int id PK
        int order_id FK
        int address_id FK
        string shipping_method
        string tracking_number
        string status
        datetime estimated_delivery
    }

    REVIEWS {
        int id PK
        int product_id FK
        int user_id FK
        int rating
        text comment
        datetime created_at
    }
```

## 2. Struktur Tabel (Data Definition Language - DDL)

### 2.1. Tabel `users`
Menyimpan informasi pelanggan dan pengguna sistem.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `username` | VARCHAR(50) | Unik |
| `email` | VARCHAR(100) | Unik |
| `password_hash`| VARCHAR(255) | |
| `first_name` | VARCHAR(50) | |
| `last_name` | VARCHAR(50) | |
| `phone_number` | VARCHAR(20) | |
| `created_at` | TIMESTAMP | Default CURRENT_TIMESTAMP |

### 2.2. Tabel `addresses`
Menyimpan alamat pengiriman pengguna.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `user_id` | INT (FK) | Merujuk ke `users.id` |
| `address_line1`| VARCHAR(255) | |
| `address_line2`| VARCHAR(255) | Opsional |
| `city` | VARCHAR(100) | |
| `state` | VARCHAR(100) | |
| `postal_code` | VARCHAR(20) | |
| `country` | VARCHAR(100) | |
| `is_default` | BOOLEAN | Penanda alamat utama |

### 2.3. Tabel `categories`
Menyimpan kategori produk (mendukung sub-kategori/hierarki).

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `name` | VARCHAR(100) | |
| `description` | TEXT | |
| `parent_id` | INT (FK) | Merujuk ke `categories.id` (Bisa Null) |

### 2.4. Tabel `products`
Menyimpan informasi produk yang dijual.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `vendor_id` | INT (FK) | Merujuk ke `users.id` (Penjual/Vendor) |
| `category_id` | INT (FK) | Merujuk ke `categories.id` |
| `name` | VARCHAR(200) | |
| `description` | TEXT | |
| `price` | DECIMAL(10,2)| |
| `stock_quantity`| INT | |
| `sku` | VARCHAR(50) | Stock Keeping Unit (Unik) |
| `image_url` | VARCHAR(255) | |
| `created_at` | TIMESTAMP | Default CURRENT_TIMESTAMP |

### 2.5. Tabel `carts`
Menyimpan sesi keranjang belanja.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `user_id` | INT (FK) | Merujuk ke `users.id` (Bisa Null untuk Guest) |
| `created_at` | TIMESTAMP | Default CURRENT_TIMESTAMP |

### 2.6. Tabel `cart_items`
Menyimpan item (produk dan jumlah) di dalam keranjang belanja.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `cart_id` | INT (FK) | Merujuk ke `carts.id` |
| `product_id` | INT (FK) | Merujuk ke `products.id` |
| `quantity` | INT | |

### 2.7. Tabel `orders`
Menyimpan informasi pesanan utama (invoice).

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `user_id` | INT (FK) | Merujuk ke `users.id` |
| `total_amount` | DECIMAL(10,2)| Total pembayaran |
| `status` | ENUM | 'pending', 'processing', 'shipped', 'delivered', 'cancelled' |
| `created_at` | TIMESTAMP | Default CURRENT_TIMESTAMP |

### 2.8. Tabel `order_items`
Menyimpan detail produk dari sebuah pesanan beserta harga saat itu.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `order_id` | INT (FK) | Merujuk ke `orders.id` |
| `product_id` | INT (FK) | Merujuk ke `products.id` |
| `quantity` | INT | |
| `price_at_time`| DECIMAL(10,2)| Harga produk pada saat dibeli |

### 2.9. Tabel `payments`
Menyimpan transaksi pembayaran dari sebuah pesanan.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `order_id` | INT (FK) | Merujuk ke `orders.id` |
| `payment_method`| VARCHAR(50) | cth: 'credit_card', 'bank_transfer', 'ewallet' |
| `amount` | DECIMAL(10,2)| |
| `status` | ENUM | 'pending', 'completed', 'failed', 'refunded' |
| `payment_date` | TIMESTAMP | |

### 2.10. Tabel `shipping`
Menyimpan detail pengiriman pesanan ke pelanggan.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `order_id` | INT (FK) | Merujuk ke `orders.id` |
| `address_id` | INT (FK) | Merujuk ke `addresses.id` |
| `shipping_method`| VARCHAR(100) | cth: 'JNE', 'SiCepat', 'GoSend' |
| `tracking_number`| VARCHAR(100) | Nomor Resi |
| `status` | ENUM | 'preparing', 'shipped', 'in_transit', 'delivered' |
| `estimated_delivery`| DATE | Estimasi tanggal sampai |

### 2.11. Tabel `reviews`
Menyimpan ulasan dan rating produk dari pelanggan.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `product_id` | INT (FK) | Merujuk ke `products.id` |
| `user_id` | INT (FK) | Merujuk ke `users.id` |
| `rating` | INT | Skala 1 - 5 |
| `comment` | TEXT | |
| `created_at` | TIMESTAMP | Default CURRENT_TIMESTAMP |

### 2.12. Tabel `roles` (Security - RBAC)
Menyimpan daftar role/jabatan pengguna.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `name` | VARCHAR(50) | cth: 'Admin', 'Seller', 'Customer' |
| `description` | TEXT | |

### 2.13. Tabel `permissions` (Security - RBAC)
Menyimpan daftar hak akses spesifik.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (PK) | Auto Increment |
| `name` | VARCHAR(100) | cth: 'create_product', 'delete_user' |
| `description` | TEXT | |

### 2.14. Tabel `user_roles` (Security - RBAC)
Menghubungkan user dengan role yang dimilikinya (Many-to-Many).

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `user_id` | INT (PK, FK) | Merujuk ke `users.id` |
| `role_id` | INT (PK, FK) | Merujuk ke `roles.id` |

### 2.15. Tabel `role_permissions` (Security - RBAC)
Menghubungkan role dengan permission yang dimilikinya (Many-to-Many).

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `role_id` | INT (PK, FK) | Merujuk ke `roles.id` |
| `permission_id` | INT (PK, FK) | Merujuk ke `permissions.id` |
