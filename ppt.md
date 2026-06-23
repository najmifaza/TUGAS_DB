# 🎤 Presentasi Proyek — Database Marketplace
### Basis Data | Oracle SQL

---

---

# SLIDE 1 — COVER

## 🛒 Sistem Database Marketplace
### Perancangan & Implementasi Basis Data Relasional

---

> **Platform:** Oracle Database
> **Teknologi:** SQL DDL · DCL · DML · Trigger · JOIN
> **Lingkup:** 18 Tabel · 3 Role · 10 Query Analitik · 3 Trigger Audit

---

---

# SLIDE 2 — DAFTAR ISI

## 📋 Agenda Presentasi

| No | Topik |
|---|---|
| 1 | Latar Belakang & Tujuan |
| 2 | Arsitektur & Struktur Database |
| 3 | Entity Relationship Diagram (ERD) |
| 4 | Sistem Keamanan: Role & GRANT |
| 5 | Alur Transaksi Customer |
| 6 | Query JOIN & Analitik |
| 7 | Sistem Trigger (Audit CCTV) |
| 8 | Kesimpulan |

---

---

# SLIDE 3 — LATAR BELAKANG

## 💡 Latar Belakang

**Permasalahan:**
- Platform marketplace membutuhkan sistem data yang **terstruktur dan aman**
- Data transaksi, produk, dan pengguna harus dikelola secara **terpisah namun terintegrasi**
- Diperlukan mekanisme **audit trail** untuk melacak setiap perubahan data kritis

**Solusi:**
- Merancang skema database relasional berbasis **Oracle SQL**
- Menerapkan **Role-Based Access Control (RBAC)** untuk keamanan data
- Mengimplementasikan **Trigger otomatis** sebagai sistem CCTV database

---

---

# SLIDE 4 — TUJUAN PROYEK

## 🎯 Tujuan Proyek

```
1. MERANCANG  →  Struktur tabel yang dinormalisasi (18 tabel, 4 domain)
2. MENGAMANKAN →  Sistem hak akses berbasis peran (3 role, prinsip least privilege)
3. MENGANALISIS →  Query JOIN kompleks untuk kebutuhan bisnis (10 query)
4. MENGOTOMASI  →  Trigger audit trail untuk 3 entitas kritis
```

**Hasil yang Diharapkan:**
- Database siap pakai untuk platform e-commerce skala menengah
- Keamanan berlapis dengan isolasi hak akses antar pengguna
- Laporan analitik bisnis real-time (penjualan, revenue, rating, dll.)

---

---

# SLIDE 5 — ARSITEKTUR DATABASE

## 🏗️ Arsitektur Database — 18 Tabel, 4 Domain

```mermaid
flowchart TD
    subgraph AKSES["🔐 Profil dan Keamanan (3 tabel)"]
        roles
        users
        user_roles
    end

    subgraph KATALOG["🛍️ Katalog Produk (4 tabel)"]
        categories
        products
        wishlists
        wishlist_items
    end

    subgraph TRANSAKSI["💳 Transaksi dan Logistik (7 tabel)"]
        addresses
        orders
        order_items
        payments
        shipping
        carts
        cart_items
    end

    subgraph AUDIT["📋 Audit & Ulasan (4 tabel)"]
        reviews
        products_backup
        orders_backup
        users_backup
    end

    AKSES -->|vendor_id| KATALOG
    AKSES -->|customer_id| TRANSAKSI
    KATALOG -->|product_id| TRANSAKSI
    TRANSAKSI -->|trigger| AUDIT
    KATALOG -->|trigger| AUDIT
    AKSES -->|trigger| AUDIT
```

---

---

# SLIDE 6 — ERD (Entity Relationship Diagram)

## 📊 Entity Relationship Diagram

```mermaid
erDiagram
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

**Relasi kunci:**
- `users` → pusat dari hampir semua relasi (customer, vendor, reviewer)
- `products` → terhubung ke katalog, transaksi, wishlist, cart, dan ulasan
- `orders` → inti transaksi yang menghubungkan pembayaran dan pengiriman

---

---

# SLIDE 7 — CONSTRAINT & DESAIN TABEL

## 🔒 Fitur Keamanan Data di Level Tabel

| Constraint | Tabel & Kolom | Fungsi |
|---|---|---|
| `UNIQUE` | `users.username`, `users.email` | Cegah akun ganda |
| `CHECK (price >= 0)` | `products.price` | Harga tidak boleh negatif |
| `CHECK (stock >= 0)` | `products.stock_quantity` | Stok tidak boleh negatif |
| `CHECK (rating BETWEEN 1 AND 5)` | `reviews.rating` | Bintang hanya 1–5 |
| `CHECK (status IN (...))` | `orders.status`, `payments.status` | Nilai status dibatasi |
| `ON DELETE CASCADE` | `order_items`, `cart_items`, dll. | Hapus otomatis baris anak |
| `DEFAULT CURRENT_TIMESTAMP` | `created_at` di banyak tabel | Waktu diisi otomatis |
| `GENERATED BY DEFAULT AS IDENTITY` | Semua kolom `id` | Auto-increment Oracle |

**Desain Khusus:**

```sql
-- price_at_time: harga snapshot saat transaksi
-- Menjaga histori harga meski produk diubah di kemudian hari
price_at_time NUMBER(10,2) NOT NULL
```

```sql
-- shipping.order_id sebagai PK sekaligus FK
-- Menjamin relasi One-to-One antara orders dan shipping
order_id NUMBER PRIMARY KEY REFERENCES orders(id)
```

---

---

# SLIDE 8 — SISTEM KEAMANAN: ROLE & GRANT

## 🔐 Role-Based Access Control (RBAC)

**Konsep:**
> Hak akses diberikan ke **ROLE** (peran), bukan langsung ke user individu.
> Jika ada 100 vendor → cukup `GRANT APP_VENDOR TO user1, user2, ...`

### 3 Role yang Didefinisikan:

```
┌─────────────────────────────────────────────────────────┐
│  APP_ADMIN    →  Tim Inti / Administrator               │
│  APP_VENDOR   →  Penjual / Merchant                     │
│  APP_CUSTOMER →  Pembeli / Customer                     │
└─────────────────────────────────────────────────────────┘
```

---

---

# SLIDE 9 — MATRIKS HAK AKSES

##  Matriks Hak Akses (GRANT Summary)

| Tabel | APP_ADMIN | APP_VENDOR | APP_CUSTOMER |
|---|:---:|:---:|:---:|
| `roles` | CRUD | — | — |
| `users` | CRUD | — | — |
| `categories` | CRUD | R | R |
| `products` | CRUD | **CRUD** | R |
| `orders` | CRUD | R | R·I·D |
| `order_items` | CRUD | R | R·I·D |
| `payments` | CRUD | — | R·I·D |
| `shipping` | CRUD | — | **R** |
| `addresses` | — | — | **CRUD** |
| `carts / cart_items` | — | — | R·I·D |
| `wishlists / items` | — | — | R·I·D |
| `reviews` | — | R | **CRUD** |
| `*_backup` (audit) | **R only** | — | — |

**Prinsip Least Privilege yang diterapkan:**
- Admin bisa **baca** log audit tapi **tidak bisa mengubah** — melindungi integritas rekam jejak
- Vendor bisa **CRUD produk** tapi hanya **baca** pesanan — tidak bisa memanipulasi transaksi
- Customer bisa **baca** katalog tapi **tidak bisa mengubah** pesanan setelah dibuat

---

---

# SLIDE 10 — ALUR TRANSAKSI CUSTOMER

## 🛒 Alur Transaksi Customer End-to-End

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

**5 Tahap Transaksi:**

| Tahap | Tabel yang Terlibat | Keterangan |
|---|---|---|
| 1. Jelajah | `products`, `categories` | Lihat katalog |
| 2. Pilih | `carts`, `cart_items`, `wishlists` | Simpan pilihan |
| 3. Checkout | `orders`, `order_items` | Buat transaksi |
| 4. Bayar | `payments` | Proses pembayaran |
| 5. Kirim | `shipping`, `addresses` | Pengiriman ke tujuan |

---

---

# SLIDE 11 — QUERY JOIN: GAMBARAN UMUM

## 🔗 10 Query JOIN Analitik Bisnis

| # | Nama Query | Tabel yang Di-JOIN | Teknik Khusus |
|---|---|---|---|
| 1 | Rekap Order Lengkap | orders, users, order_items, products | Multi INNER JOIN |
| 2 | Laporan Penjualan Per Vendor | products, users, order_items | GROUP BY + SUM |
| 3 | Produk Terlaris | products, categories, order_items | **RANK() OVER()** |
| 4 | Revenue Per Kategori | categories, products, order_items | GROUP BY + SUM |
| 5 | Riwayat Belanja Customer | users, orders, payments, shipping, addresses | **LEFT JOIN** |
| 6 | Wishlist Belum Dibeli | wishlists, products, users | **NOT EXISTS** |
| 7 | Isi Keranjang Aktif | users, carts, cart_items, products | Multi INNER JOIN |
| 8 | Rating Produk Tertinggi | products, categories, reviews | AVG, MIN, MAX |
| 9 | Log Audit CCTV | products_backup, products | **LEFT JOIN** |
| 10 | Tagihan Belum Lunas | payments, orders, users, products | **LISTAGG()** |

---

---

# SLIDE 12 — QUERY JOIN: CONTOH KUNCI

## 🔍 Highlight Query Penting

### Query 3 — Produk Terlaris (Window Function)
```sql
SELECT
    RANK() OVER (ORDER BY SUM(oi.quantity) DESC) AS "Peringkat",
    p.name   AS "Nama Produk",
    c.name   AS "Kategori",
    SUM(oi.quantity)                AS "Total Unit Terjual",
    SUM(oi.quantity * oi.price_at_time) AS "Total Omzet (Rp)"
FROM products p
JOIN categories c   ON p.category_id = c.id
JOIN order_items oi ON p.id          = oi.product_id
GROUP BY p.id, p.name, c.name, p.price
ORDER BY SUM(oi.quantity) DESC;
```
> `RANK()` memberikan nomor peringkat real-time tanpa mengurangi jumlah baris

---

### Query 6 — Wishlist Belum Dibeli (Correlated Subquery)
```sql
WHERE NOT EXISTS (
    SELECT 1 FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    WHERE o.customer_id = wl.user_id
      AND oi.product_id = wi.product_id
)
```
> Berguna untuk fitur **rekomendasi**: *"Produk di wishlist kamu belum dibeli!"*

---

### Query 10 — LISTAGG (Agregasi String)
```sql
LISTAGG(p.name, ', ') WITHIN GROUP (ORDER BY p.name) AS "Produk Dipesan"
```
> Menggabungkan banyak produk dalam satu order menjadi satu baris teks

---

---

# SLIDE 13 — SISTEM TRIGGER (AUDIT CCTV)

## 📋 Trigger — Sistem Audit Otomatis

**Apa itu Trigger?**
> Blok PL/SQL yang **berjalan otomatis** saat ada operasi INSERT, UPDATE, atau DELETE pada tabel tertentu — tanpa perlu dipanggil manual.

### 3 Trigger yang Diimplementasikan:

```
┌────────────────────────────────────────────────────────────────┐
│  trg_products_audit  →  Memantau perubahan tabel products      │
│  trg_orders_audit    →  Memantau perubahan tabel orders        │
│  trg_users_audit     →  Memantau perubahan tabel users         │
└────────────────────────────────────────────────────────────────┘
```

### Cara Kerja:

```sql
CREATE OR REPLACE TRIGGER trg_products_audit
AFTER INSERT OR UPDATE OR DELETE ON products
FOR EACH ROW
BEGIN
    INSERT INTO products_backup (
        product_id, name, old_price, old_stock,
        action_type, action_by_user
    ) VALUES (
        :OLD.id, :OLD.name, :OLD.price, :OLD.stock_quantity,
        CASE WHEN INSERTING THEN 'INSERT'
             WHEN UPDATING  THEN 'UPDATE'
             ELSE 'DELETE' END,
        USER   -- nama user Oracle yang menjalankan perintah
    );
END;
```

### Data yang Dicatat:

| Kolom | Isi |
|---|---|
| `action_type` | `INSERT` / `UPDATE` / `DELETE` |
| `action_by_user` | Username Oracle pelaku |
| `old_price`, `old_stock` | Nilai **sebelum** diubah |
| `backup_date` | Timestamp otomatis |

---

---

# SLIDE 14 — DEMO: SKENARIO PENGGUNAAN

## 🎬 Skenario Demo Nyata

### Skenario 1: Admin Memantau Aktivitas
```sql
-- Admin melihat log perubahan produk 7 hari terakhir
SELECT pb.action_type, pb.action_by_user, pb.name,
       pb.old_price, p.price AS harga_baru,
       TO_CHAR(pb.backup_date, 'DD-Mon-YYYY HH24:MI') AS waktu
FROM products_backup pb
LEFT JOIN products p ON pb.product_id = p.id
WHERE pb.backup_date >= SYSDATE - 7
ORDER BY pb.backup_date DESC;
```

### Skenario 2: Customer Melihat Wishlist Belum Dibeli
```sql
-- Tampilkan reminder produk wishlist yang belum dibeli
SELECT u.username, p.name AS produk, p.price AS harga
FROM wishlists wl
JOIN wishlist_items wi ON wl.id = wi.wishlist_id
JOIN products p        ON wi.product_id = p.id
JOIN users u           ON wl.user_id = u.id
WHERE NOT EXISTS (
    SELECT 1 FROM orders o JOIN order_items oi ON o.id = oi.order_id
    WHERE o.customer_id = wl.user_id AND oi.product_id = wi.product_id
);
```

### Skenario 3: Vendor Melihat Revenue Produknya
```sql
-- Vendor melihat performa penjualan produk miliknya
SELECT p.name, SUM(oi.quantity) AS terjual,
       SUM(oi.quantity * oi.price_at_time) AS revenue
FROM products p
JOIN order_items oi ON p.id = oi.product_id
WHERE p.vendor_id = :vendor_id_saya
GROUP BY p.name ORDER BY revenue DESC;
```

---

---

# SLIDE 15 — STATISTIK PROYEK

## 📊 Ringkasan Proyek

```
┌──────────────────────────────────────────────────────────┐
│                   STATISTIK DATABASE                     │
├─────────────────────┬────────────────────────────────────┤
│  Total Tabel        │  18 tabel                          │
│  Domain Fungsional  │  4 domain                          │
│  Role Keamanan      │  3 role (Admin, Vendor, Customer)  │
│  Query JOIN         │  10 query analitik bisnis          │
│  Trigger Audit      │  3 trigger (produk, order, user)   │
│  Tabel Backup       │  3 tabel audit trail               │
│  Tipe Constraint    │  PK, FK, UNIQUE, CHECK, DEFAULT    │
│  Teknik JOIN        │  INNER, LEFT, NOT EXISTS           │
│  Fungsi Analitik    │  RANK(), LISTAGG(), AVG/MIN/MAX    │
│  Platform           │  Oracle Database                   │
└─────────────────────┴────────────────────────────────────┘
```

---

---

# SLIDE 16 — KESIMPULAN

## ✅ Kesimpulan

### Yang Berhasil Diimplementasikan:

1. **Desain Skema** — 18 tabel ternormalisasi dengan constraint lengkap untuk menjaga integritas data

2. **Keamanan RBAC** — 3 role dengan prinsip *least privilege* yang memisahkan akses admin, vendor, dan customer secara ketat

3. **Query Analitik** — 10 query JOIN kompleks menggunakan Window Function, Correlated Subquery, dan fungsi agregat Oracle

4. **Sistem Audit** — 3 trigger otomatis yang merekam setiap perubahan data kritis sebagai *audit trail*

5. **Alur Bisnis** — Siklus transaksi lengkap: browse → cart → checkout → payment → shipping → review

### Pelajaran yang Dipetik:
- Pemilihan tipe JOIN (`INNER` vs `LEFT`) sangat menentukan kelengkapan data hasil query
- `price_at_time` adalah pola penting untuk menjaga akurasi histori transaksi
- Trigger adalah cara efektif mengotomasi audit tanpa mengubah kode aplikasi

---

---

# SLIDE 17 — TERIMA KASIH

## 🙏 Terima Kasih

---

> *"Good data architecture is invisible — it just works."*

---

### File Pendukung Proyek:

| File | Keterangan |
|---|---|
| `schema.sql` | Definisi semua tabel + GRANT |
| `createuser.sql` | Struktur tabel & hak akses |
| `InsertProduct&Category.sql` | Data produk & kategori |
| `insertothers.sql` | Data transaksi, order, pembayaran, dll. |
| `trigger.sql` | Trigger audit otomatis |
| `join copy.sql` | 10 query JOIN analitik |
| `flowchart.md` | ERD & diagram alur |
| `PENJELASAN_JOIN.md` | Penjelasan detail query JOIN |
| `PENJELASAN_createroledangrant.md` | Penjelasan detail DDL & DCL |
| `ppt.md` | Materi presentasi ini |

---

**❓ Sesi Tanya Jawab**
