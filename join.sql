-- ==============================================================================
-- join.sql
-- Simulasi Query JOIN untuk Database Marketplace
-- Jalankan setelah: schema.sql, createuser.sql, InsertProduct&Category.sql, insertothers.sql
-- ==============================================================================


-- ==============================================================================
-- QUERY 1: REKAP ORDER LENGKAP
-- Menampilkan siapa membeli apa, berapa banyak, dan status ordernya
-- JOIN: orders + users + order_items + products
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 2: LAPORAN PENJUALAN PER VENDOR
-- Total produk terjual dan revenue untuk setiap brand/vendor
-- JOIN: products + users (vendor) + order_items
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 3: PRODUK TERLARIS
-- Ranking produk berdasarkan total unit yang berhasil terjual
-- JOIN: products + order_items + categories
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 4: REVENUE PER KATEGORI
-- Total omzet yang dihasilkan dari setiap kategori produk
-- JOIN: categories + products + order_items
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 5: RIWAYAT BELANJA CUSTOMER LENGKAP
-- Menampilkan order, status pembayaran, dan info pengiriman tiap customer
-- JOIN: users + orders + payments + shipping + addresses
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 6: WISHLIST VS YANG SUDAH DIBELI
-- Produk yang ada di wishlist tapi BELUM pernah dibeli oleh customer yang sama
-- JOIN: wishlists + wishlist_items + products | LEFT JOIN + NOT EXISTS
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 7: ISI KERANJANG BELANJA AKTIF
-- Menampilkan isi cart setiap customer beserta total estimasi belanja
-- JOIN: users + carts + cart_items + products
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 8: PRODUK DENGAN RATING TERTINGGI
-- Rata-rata rating setiap produk beserta jumlah ulasan yang masuk
-- JOIN: products + reviews + users (reviewer)
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 9: LOG AUDIT PERUBAHAN PRODUK (CCTV)
-- Menampilkan rekam jejak siapa mengubah/menghapus produk apa dan kapan
-- JOIN: products_backup + products (LEFT JOIN agar produk yang dihapus tetap muncul)
-- ==============================================================================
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


-- ==============================================================================
-- QUERY 10: PEMBAYARAN BELUM LUNAS BESERTA DETAIL ORDER
-- Menampilkan semua tagihan pending/refunded dengan info customer dan produk
-- JOIN: payments + orders + users + order_items + products
-- ==============================================================================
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
