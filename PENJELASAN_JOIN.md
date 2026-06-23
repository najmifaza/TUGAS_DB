# 📄 Penjelasan Query JOIN — Database Marketplace

> **File sumber:** `join copy.sql`
> **Deskripsi:** Simulasi Query JOIN untuk Database Marketplace
> **Prasyarat:** Jalankan setelah `schema.sql`, `createuser.sql`, `InsertProduct&Category.sql`, `insertothers.sql`

---

## Daftar Isi

1. [Query 1 — Rekap Order Lengkap](#query-1--rekap-order-lengkap)
2. [Query 2 — Laporan Penjualan Per Vendor](#query-2--laporan-penjualan-per-vendor)
3. [Query 3 — Produk Terlaris](#query-3--produk-terlaris)
4. [Query 4 — Revenue Per Kategori](#query-4--revenue-per-kategori)
5. [Query 5 — Riwayat Belanja Customer Lengkap](#query-5--riwayat-belanja-customer-lengkap)
6. [Query 6 — Wishlist vs Yang Sudah Dibeli](#query-6--wishlist-vs-yang-sudah-dibeli)
7. [Query 7 — Isi Keranjang Belanja Aktif](#query-7--isi-keranjang-belanja-aktif)
8. [Query 8 — Produk dengan Rating Tertinggi](#query-8--produk-dengan-rating-tertinggi)
9. [Query 9 — Log Audit Perubahan Produk (CCTV)](#query-9--log-audit-perubahan-produk-cctv)
10. [Query 10 — Pembayaran Belum Lunas](#query-10--pembayaran-belum-lunas)
11. [Ringkasan Peta JOIN](#️-ringkasan-peta-join)
12. [Konsep Kunci](#konsep-kunci)

---

## QUERY 1 — Rekap Order Lengkap

**Tujuan:** Menampilkan siapa membeli apa, berapa qty, dan berapa totalnya.

```sql
SELECT
    o.id                                        AS "ID Order",
    u.first_name || ' ' || u.last_name         AS "Nama Customer",
    p.name                                      AS "Nama Produk",
    oi.quantity                                 AS "Qty",
    oi.price_at_time                            AS "Harga Saat Beli",
    oi.quantity * oi.price_at_time             AS "Subtotal",
    o.total_amount                              AS "Total Order",
    o.status                                    AS "Status Order",
    TO_CHAR(o.created_at, 'DD-Mon-YYYY')       AS "Tanggal Order"
FROM orders o
JOIN users u        ON o.customer_id  = u.id
JOIN order_items oi ON o.id           = oi.order_id
JOIN products p     ON oi.product_id  = p.id
ORDER BY o.id, p.name;
```

| Kolom | Sumber | Keterangan |
|---|---|---|
| `ID Order` | `orders.id` | Nomor unik transaksi |
| `Nama Customer` | `users.first_name + last_name` | Gabung dua kolom string |
| `Nama Produk` | `products.name` | Nama produk yang dibeli |
| `Qty` | `order_items.quantity` | Jumlah item per produk |
| `Harga Saat Beli` | `order_items.price_at_time` | Harga pada saat transaksi (bukan harga saat ini) |
| `Subtotal` | `qty × harga_saat_beli` | Dihitung langsung di query |
| `Total Order` | `orders.total_amount` | Nilai keseluruhan order |
| `Status Order` | `orders.status` | misal: pending, completed, dll |

**Alur JOIN:** `orders → users` (siapa yang beli) → `order_items` (item apa saja) → `products` (detail produknya).

---

## QUERY 2 — Laporan Penjualan Per Vendor

**Tujuan:** Menghitung total revenue tiap vendor/penjual, diurutkan dari yang paling besar.

```sql
SELECT
    u.first_name || ' ' || u.last_name         AS "Nama Vendor",
    u.username                                  AS "Username Vendor",
    COUNT(DISTINCT p.id)                        AS "Jumlah Produk Dijual",
    SUM(oi.quantity)                            AS "Total Unit Terjual",
    SUM(oi.quantity * oi.price_at_time)        AS "Total Revenue (Rp)"
FROM products p
JOIN users u        ON p.vendor_id    = u.id
JOIN order_items oi ON p.id           = oi.product_id
GROUP BY u.id, u.first_name, u.last_name, u.username
ORDER BY SUM(oi.quantity * oi.price_at_time) DESC;
```

- `COUNT(DISTINCT p.id)` → berapa **jenis** produk yang berhasil terjual
- `SUM(oi.quantity)` → total **unit** yang keluar
- `SUM(qty × price_at_time)` → total **pendapatan (revenue)** dalam rupiah
- Diurutkan `DESC` berdasarkan revenue — **vendor terlaris di atas**

---

## QUERY 3 — Produk Terlaris

**Tujuan:** Ranking produk berdasarkan total unit terjual.

```sql
SELECT
    RANK() OVER (ORDER BY SUM(oi.quantity) DESC) AS "Peringkat",
    p.name                                        AS "Nama Produk",
    c.name                                        AS "Kategori",
    p.price                                       AS "Harga Satuan (Rp)",
    SUM(oi.quantity)                              AS "Total Unit Terjual",
    SUM(oi.quantity * oi.price_at_time)          AS "Total Omzet (Rp)"
FROM products p
JOIN categories c   ON p.category_id  = c.id
JOIN order_items oi ON p.id           = oi.product_id
GROUP BY p.id, p.name, c.name, p.price
ORDER BY SUM(oi.quantity) DESC;
```

> 🔑 **Window Function `RANK()`** — berbeda dengan `ORDER BY` biasa, `RANK()` memberikan nomor peringkat 1, 2, 3... kepada setiap produk berdasarkan total penjualan. Jika ada dua produk dengan total yang sama, keduanya mendapat peringkat yang sama dan peringkat berikutnya dilewati.

- JOIN: `products → categories` (ambil nama kategori) + `order_items` (hitung penjualan)
- `GROUP BY p.id, p.name, c.name, p.price` wajib karena ada fungsi agregat `SUM`

---

## QUERY 4 — Revenue Per Kategori

**Tujuan:** Mengetahui kategori produk mana yang paling menghasilkan revenue.

```sql
SELECT
    c.name                                      AS "Kategori Produk",
    COUNT(DISTINCT p.id)                        AS "Jumlah Produk",
    SUM(oi.quantity)                            AS "Total Unit Terjual",
    SUM(oi.quantity * oi.price_at_time)        AS "Total Revenue (Rp)"
FROM categories c
JOIN products p     ON c.id           = p.category_id
JOIN order_items oi ON p.id           = oi.product_id
GROUP BY c.id, c.name
ORDER BY SUM(oi.quantity * oi.price_at_time) DESC;
```

- `COUNT(DISTINCT p.id)` → berapa produk **unik** di kategori itu
- `SUM(oi.quantity)` → total unit **semua produk** dalam kategori
- `SUM(qty × price)` → total **omzet** kategori
- Diurutkan dari kategori dengan revenue tertinggi

---

## QUERY 5 — Riwayat Belanja Customer Lengkap

**Tujuan:** Melihat perjalanan transaksi customer dari order → bayar → kirim.

```sql
SELECT
    u.first_name || ' ' || u.last_name         AS "Nama Customer",
    o.id                                        AS "ID Order",
    o.total_amount                              AS "Total Bayar (Rp)",
    o.status                                    AS "Status Order",
    pay.payment_method                          AS "Metode Bayar",
    pay.status                                  AS "Status Bayar",
    sh.shipping_method                          AS "Kurir",
    sh.tracking_number                          AS "No. Resi",
    sh.status                                   AS "Status Pengiriman",
    a.city                                      AS "Kota Tujuan"
FROM users u
JOIN orders o       ON u.id           = o.customer_id
JOIN payments pay   ON o.id           = pay.order_id
LEFT JOIN shipping sh ON o.id         = sh.order_id
LEFT JOIN addresses a ON sh.address_id = a.id
ORDER BY u.first_name, o.id;
```

> ⚠️ **`LEFT JOIN`** dipakai untuk `shipping` dan `addresses` — artinya order yang **belum dikirim** tetap muncul (nilainya `NULL` di kolom pengiriman). Kalau pakai `INNER JOIN`, order yang belum dikirim akan hilang dari hasil.

**5 tabel yang di-JOIN:** `users`, `orders`, `payments`, `shipping`, `addresses`

| Tipe JOIN | Tabel | Alasan |
|---|---|---|
| `INNER JOIN` | `orders`, `payments` | Setiap order pasti punya pembayaran |
| `LEFT JOIN` | `shipping` | Order bisa saja belum dikirim |
| `LEFT JOIN` | `addresses` | Data alamat opsional |

---

## QUERY 6 — Wishlist vs Yang Sudah Dibeli

**Tujuan:** Menemukan produk yang ada di wishlist customer tapi **belum pernah dibeli**.

```sql
SELECT
    u.first_name || ' ' || u.last_name         AS "Nama Customer",
    p.name                                      AS "Produk di Wishlist",
    p.price                                     AS "Harga (Rp)",
    c.name                                      AS "Kategori",
    'Belum Dibeli'                              AS "Status"
FROM wishlists wl
JOIN wishlist_items wi  ON wl.id         = wi.wishlist_id
JOIN products p         ON wi.product_id = p.id
JOIN categories c       ON p.category_id = c.id
JOIN users u            ON wl.user_id    = u.id
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    WHERE o.customer_id = wl.user_id
      AND oi.product_id = wi.product_id
)
ORDER BY u.first_name, p.name;
```

> 🔑 **`NOT EXISTS` (Correlated Subquery)** — untuk setiap baris wishlist, SQL mengecek apakah ada order dari customer yang sama untuk produk yang sama. Kalau tidak ada → tampilkan.

**Cara kerja:**
1. Ambil semua item di wishlist setiap customer
2. Untuk setiap item, cek apakah customer tersebut pernah memesan produk itu
3. Jika **tidak pernah** → masukkan ke hasil

Berguna untuk fitur **reminder/rekomendasi**: *"Kamu punya ini di wishlist, yuk beli sekarang!"*

---

## QUERY 7 — Isi Keranjang Belanja Aktif

**Tujuan:** Melihat isi cart setiap customer beserta subtotal per item.

```sql
SELECT
    u.first_name || ' ' || u.last_name         AS "Nama Customer",
    p.name                                      AS "Produk di Keranjang",
    ci.quantity                                 AS "Qty",
    p.price                                     AS "Harga Satuan (Rp)",
    ci.quantity * p.price                       AS "Subtotal (Rp)"
FROM users u
JOIN carts ca       ON u.id           = ca.user_id
JOIN cart_items ci  ON ca.id          = ci.cart_id
JOIN products p     ON ci.product_id  = p.id
ORDER BY u.first_name, p.name;
```

> ⚠️ **Perbedaan dengan Query 1:** Subtotal dihitung menggunakan `p.price` (harga **saat ini**), bukan `price_at_time`. Artinya jika harga produk berubah setelah ditambahkan ke cart, subtotal di sini akan mengikuti harga terbaru.

**Alur JOIN:** `users → carts` (keranjang milik siapa) → `cart_items` (isi keranjang) → `products` (detail produk)

---

## QUERY 8 — Produk dengan Rating Tertinggi

**Tujuan:** Menampilkan statistik ulasan per produk, diurutkan dari yang paling baik.

```sql
SELECT
    p.name                                      AS "Nama Produk",
    c.name                                      AS "Kategori",
    COUNT(r.id)                                 AS "Jumlah Ulasan",
    ROUND(AVG(r.rating), 1)                     AS "Rating Rata-rata",
    MIN(r.rating)                               AS "Rating Terendah",
    MAX(r.rating)                               AS "Rating Tertinggi"
FROM products p
JOIN categories c   ON p.category_id = c.id
JOIN reviews r      ON p.id          = r.product_id
GROUP BY p.id, p.name, c.name
ORDER BY AVG(r.rating) DESC, COUNT(r.id) DESC;
```

| Fungsi Agregat | Arti |
|---|---|
| `COUNT(r.id)` | Jumlah review yang masuk |
| `ROUND(AVG(r.rating), 1)` | Rata-rata bintang (1 angka desimal) |
| `MIN(r.rating)` | Rating terburuk yang pernah diberikan |
| `MAX(r.rating)` | Rating terbaik yang pernah diberikan |

**Logika pengurutan:** Rating rata-rata tertinggi dulu, jika seri → yang paling banyak review di atas.

---

## QUERY 9 — Log Audit Perubahan Produk (CCTV)

**Tujuan:** Melacak rekam jejak perubahan/penghapusan produk dari tabel audit `products_backup`.

```sql
SELECT
    pb.backup_id                                AS "ID Log",
    pb.action_type                              AS "Aksi",
    pb.action_by_user                           AS "Dilakukan Oleh",
    pb.name                                     AS "Nama Produk (saat aksi)",
    pb.old_price                                AS "Harga Lama (Rp)",
    pb.old_stock                                AS "Stok Lama",
    p.price                                     AS "Harga Sekarang (Rp)",
    p.stock_quantity                            AS "Stok Sekarang",
    TO_CHAR(pb.backup_date, 'DD-Mon-YYYY HH24:MI:SS') AS "Waktu Aksi"
FROM products_backup pb
LEFT JOIN products p ON pb.product_id = p.id
ORDER BY pb.backup_date DESC;
```

> ⚠️ **`LEFT JOIN`** dipakai karena produk yang **sudah dihapus** tidak ada lagi di tabel `products`, tapi jejaknya masih ada di `products_backup`. `LEFT JOIN` memastikan log audit tetap muncul walaupun produk aslinya sudah tidak ada (nilainya `NULL`).

**Perbandingan data:**

| Kolom Lama (dari backup) | Kolom Sekarang (dari products) |
|---|---|
| `pb.old_price` | `p.price` |
| `pb.old_stock` | `p.stock_quantity` |

- `TO_CHAR(..., 'DD-Mon-YYYY HH24:MI:SS')` → format waktu lengkap sampai detik
- Diurutkan `DESC` → log terbaru tampil paling atas

---

## QUERY 10 — Pembayaran Belum Lunas

**Tujuan:** Menampilkan semua tagihan yang belum lunas atau diminta refund beserta produk yang dipesan.

```sql
SELECT
    pay.id                                      AS "ID Pembayaran",
    u.first_name || ' ' || u.last_name         AS "Nama Customer",
    u.email                                     AS "Email",
    u.phone_number                              AS "No. HP",
    pay.payment_method                          AS "Metode Bayar",
    pay.amount                                  AS "Jumlah Tagihan (Rp)",
    pay.status                                  AS "Status Pembayaran",
    o.status                                    AS "Status Order",
    LISTAGG(p.name, ', ')
        WITHIN GROUP (ORDER BY p.name)         AS "Produk Dipesan",
    TO_CHAR(pay.payment_date, 'DD-Mon-YYYY')   AS "Tanggal Pembayaran"
FROM payments pay
JOIN orders o       ON pay.order_id   = o.id
JOIN users u        ON o.customer_id  = u.id
JOIN order_items oi ON o.id           = oi.order_id
JOIN products p     ON oi.product_id  = p.id
WHERE pay.status IN ('pending', 'refunded')
GROUP BY pay.id, u.first_name, u.last_name, u.email, u.phone_number,
         pay.payment_method, pay.amount, pay.status, o.status, pay.payment_date
ORDER BY pay.status, pay.payment_date;
```

> 🔑 **`LISTAGG(kolom, pemisah) WITHIN GROUP (ORDER BY ...)`** adalah fungsi Oracle spesifik yang **menggabungkan banyak baris menjadi satu string**. Contoh: jika satu order berisi 3 produk, hasilnya `"Baju, Celana, Sepatu"` dalam satu sel — bukan 3 baris terpisah.

- `WHERE pay.status IN ('pending', 'refunded')` → hanya tampilkan tagihan bermasalah
- `GROUP BY` wajib karena ada `LISTAGG` yang bersifat agregat
- Diurutkan berdasarkan **status** dulu, lalu **tanggal pembayaran**

---

## 🗺️ Ringkasan Peta JOIN

```
Query 1  : orders ──── users, order_items, products          (4 tabel, INNER JOIN)
Query 2  : products ── users(vendor), order_items            (3 tabel, INNER JOIN)
Query 3  : products ── categories, order_items + RANK()      (3 tabel + window function)
Query 4  : categories ─ products, order_items                (3 tabel, INNER JOIN)
Query 5  : users ───── orders, payments + LEFT shipping/addr (5 tabel, campuran)
Query 6  : wishlists ─ products, categories, users           (5 tabel + NOT EXISTS)
Query 7  : users ───── carts, cart_items, products           (4 tabel, INNER JOIN)
Query 8  : products ── categories, reviews + agregat rating  (3 tabel + AVG/MIN/MAX)
Query 9  : products_backup LEFT JOIN products                (2 tabel, LEFT JOIN)
Query 10 : payments ── orders, users, order_items, products  (5 tabel + LISTAGG)
```

---

## Konsep Kunci

| Konsep | Penjelasan |
|---|---|
| `INNER JOIN` | Hanya mengambil data yang **cocok di kedua tabel**. Baris yang tidak punya pasangan akan dibuang. |
| `LEFT JOIN` | Ambil **semua baris dari tabel kiri**, tabel kanan boleh `NULL` jika tidak ada pasangan. |
| `NOT EXISTS` | Correlated subquery untuk **filter negatif** — tampilkan data yang tidak punya pasangan di subquery. |
| `RANK() OVER (...)` | Window function untuk memberikan **nomor peringkat** tanpa mengurangi jumlah baris. |
| `LISTAGG(...) WITHIN GROUP (...)` | Fungsi Oracle untuk **menggabungkan banyak nilai menjadi satu string** dalam satu baris. |
| `GROUP BY` | Wajib dipakai saat menggunakan fungsi agregat (`SUM`, `COUNT`, `AVG`, `MIN`, `MAX`). |
| `TO_CHAR(tanggal, format)` | Fungsi Oracle untuk **memformat tanggal** menjadi string yang mudah dibaca. |
| `LISTAGG` | Hanya tersedia di **Oracle Database** — berbeda dengan `GROUP_CONCAT` di MySQL. |
