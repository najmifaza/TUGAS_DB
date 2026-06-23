-- ==============================================================================
-- insertothers.sql
-- Simulasi data untuk semua tabel yang belum terisi
-- Urutan eksekusi: schema.sql -> createuser.sql -> InsertProduct&Category.sql -> insertothers.sql
-- ==============================================================================

-- ==============================================================================
-- 1. ROLES
-- ==============================================================================
INSERT INTO roles (name) VALUES ('APP_ADMIN');
INSERT INTO roles (name) VALUES ('APP_VENDOR');
INSERT INTO roles (name) VALUES ('APP_CUSTOMER');
COMMIT;

-- ==============================================================================
-- 2. ADDRESSES (10 alamat untuk customer)
-- ==============================================================================
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI'), 'Jl. Merdeka No. 12', 'Purwokerto', 'Jawa Tengah', '53111', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'KALINA_BRILIANI'), 'Jl. Sudirman No. 5', 'Purwokerto', 'Jawa Tengah', '53112', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN'), 'Jl. Ahmad Yani No. 88', 'Purwokerto', 'Jawa Tengah', '53113', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'SEKAR_MAHESWARI'), 'Jl. Gatot Subroto No. 3', 'Purwokerto', 'Jawa Tengah', '53114', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA'), 'Jl. Diponegoro No. 17', 'Purwokerto', 'Jawa Tengah', '53115', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'JAVA_SETIAWAN'), 'Jl. Soekarno Hatta No. 45', 'Purwokerto', 'Jawa Tengah', '53116', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI'), 'Jl. Veteran No. 22', 'Purwokerto', 'Jawa Tengah', '53117', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'AYESHA_AZALIA'), 'Jl. Pemuda No. 9', 'Purwokerto', 'Jawa Tengah', '53118', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'ABIYYU_RABBANI'), 'Jl. Jend. Soedirman No. 100', 'Purwokerto', 'Jawa Tengah', '53119', 1);
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES ((SELECT id FROM users WHERE username = 'MUHAMMAD_ABIMANYU'), 'Jl. Raya Baturaden No. 7', 'Purwokerto', 'Jawa Tengah', '53120', 1);
COMMIT;

-- ==============================================================================
-- 3. WISHLISTS (1 per customer, user_id UNIQUE)
-- ==============================================================================
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'KALINA_BRILIANI'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'SEKAR_MAHESWARI'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'JAVA_SETIAWAN'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'AYESHA_AZALIA'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'ABIYYU_RABBANI'));
INSERT INTO wishlists (user_id) VALUES ((SELECT id FROM users WHERE username = 'MUHAMMAD_ABIMANYU'));
COMMIT;

-- ==============================================================================
-- 4. WISHLIST ITEMS
-- ==============================================================================
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI')), (SELECT id FROM products WHERE sku = 'APP-IP15-P256'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI')), (SELECT id FROM products WHERE sku = 'SNY-WH-XM5'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'KALINA_BRILIANI')), (SELECT id FROM products WHERE sku = 'ADI-UB-L01'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'KALINA_BRILIANI')), (SELECT id FROM products WHERE sku = 'NIK-AF1-07'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN')), (SELECT id FROM products WHERE sku = 'APP-MBP-M314'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN')), (SELECT id FROM products WHERE sku = 'ASU-ROG-G14'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'SEKAR_MAHESWARI')), (SELECT id FROM products WHERE sku = 'SAM-S24-ULT'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'SEKAR_MAHESWARI')), (SELECT id FROM products WHERE sku = 'LOG-MX-M3S'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA')), (SELECT id FROM products WHERE sku = 'SNY-PS5-DSC'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA')), (SELECT id FROM products WHERE sku = 'XIA-14-256'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN')), (SELECT id FROM products WHERE sku = 'LOG-GPX-KEY'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI')), (SELECT id FROM products WHERE sku = 'ASU-VB-M14'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'AYESHA_AZALIA')), (SELECT id FROM products WHERE sku = 'PAN-LUM-G85'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'ABIYYU_RABBANI')), (SELECT id FROM products WHERE sku = 'XIA-RVC-S10'));
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES ((SELECT id FROM wishlists WHERE user_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_ABIMANYU')), (SELECT id FROM products WHERE sku = 'PAN-AC-INV1'));
COMMIT;

-- ==============================================================================
-- 5. CARTS (1 per customer, user_id UNIQUE)
-- ==============================================================================
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'KALINA_BRILIANI'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'SEKAR_MAHESWARI'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'JAVA_SETIAWAN'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'AYESHA_AZALIA'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'ABIYYU_RABBANI'));
INSERT INTO carts (user_id) VALUES ((SELECT id FROM users WHERE username = 'MUHAMMAD_ABIMANYU'));
COMMIT;

-- ==============================================================================
-- 6. CART ITEMS
-- ==============================================================================
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI')), (SELECT id FROM products WHERE sku = 'NIK-DF-M01'), 2);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI')), (SELECT id FROM products WHERE sku = 'LOG-MX-M3S'), 1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'KALINA_BRILIANI')), (SELECT id FROM products WHERE sku = 'PUM-SUD-C01'), 1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'KALINA_BRILIANI')), (SELECT id FROM products WHERE sku = 'ADI-TR-J23'), 1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA')), (SELECT id FROM products WHERE sku = 'ASU-VB-M14'), 1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN')), (SELECT id FROM products WHERE sku = 'LOG-GPX-KEY'), 1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN')), (SELECT id FROM products WHERE sku = 'LOG-MX-M3S'), 1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI')), (SELECT id FROM products WHERE sku = 'SAM-TV-Q55'), 1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'AYESHA_AZALIA')), (SELECT id FROM products WHERE sku = 'PAN-LUM-G85'), 1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'ABIYYU_RABBANI')), (SELECT id FROM products WHERE sku = 'PUM-CH-BAG'), 2);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES ((SELECT id FROM carts WHERE user_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_ABIMANYU')), (SELECT id FROM products WHERE sku = 'XIA-RVC-S10'), 1);
COMMIT;

-- ==============================================================================
-- 7. ORDERS
-- Kalkulasi total: harga produk x qty
-- ==============================================================================
-- MEYDINA: Sony WH-1000XM5 (5999000) + Nike Dri-FIT (499000) = 6498000
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI'), 6498000, 'delivered');
-- KALINA: Adidas Ultraboost (3300000)
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'KALINA_BRILIANI'), 3300000, 'shipped');
-- MUHAMMAD_RAMADHAN: Samsung Galaxy S24 Ultra (21999000)
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN'), 21999000, 'delivered');
-- SEKAR: Sony PS5 (9500000)
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'SEKAR_MAHESWARI'), 9500000, 'processing');
-- FAKHRI: Nike Air Force 1 (1549000)
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA'), 1549000, 'pending');
-- JAVA: Logitech MX Master (1850000) + G Pro X (2100000) = 3950000
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'JAVA_SETIAWAN'), 3950000, 'delivered');
-- DAFA: Asus Vivobook (11500000)
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI'), 11500000, 'shipped');
-- AYESHA: Sony WH-1000XM5 (5999000)
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'AYESHA_AZALIA'), 5999000, 'delivered');
-- ABIYYU: Adidas Tiro Jacket (1200000) + Puma Duffel Bag (699000) = 1899000
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'ABIYYU_RABBANI'), 1899000, 'cancelled');
-- MUHAMMAD_ABIMANYU: Panasonic AC (4500000)
INSERT INTO orders (customer_id, total_amount, status) VALUES ((SELECT id FROM users WHERE username = 'MUHAMMAD_ABIMANYU'), 4500000, 'processing');
COMMIT;

-- ==============================================================================
-- 8. ORDER ITEMS
-- Setiap customer hanya punya 1 order, aman pakai ROWNUM = 1
-- ==============================================================================
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'SNY-WH-XM5'), 1, 5999000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'NIK-DF-M01'), 1, 499000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'KALINA_BRILIANI') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'ADI-UB-L01'), 1, 3300000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'SAM-S24-ULT'), 1, 21999000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'SEKAR_MAHESWARI') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'SNY-PS5-DSC'), 1, 9500000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'NIK-AF1-07'), 1, 1549000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'LOG-MX-M3S'), 1, 1850000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'LOG-GPX-KEY'), 1, 2100000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'ASU-VB-M14'), 1, 11500000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'AYESHA_AZALIA') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'SNY-WH-XM5'), 1, 5999000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'ABIYYU_RABBANI') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'ADI-TR-J23'), 1, 1200000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'ABIYYU_RABBANI') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'PUM-CH-BAG'), 1, 699000);
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_ABIMANYU') AND ROWNUM = 1), (SELECT id FROM products WHERE sku = 'PAN-AC-INV1'), 1, 4500000);
COMMIT;

-- ==============================================================================
-- 9. PAYMENTS
-- delivered/shipped -> completed | processing/pending -> pending | cancelled -> refunded
-- ==============================================================================
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI') AND ROWNUM = 1), 'Transfer Bank', 6498000, 'completed');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'KALINA_BRILIANI') AND ROWNUM = 1), 'QRIS', 3300000, 'completed');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN') AND ROWNUM = 1), 'Kartu Kredit', 21999000, 'completed');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'SEKAR_MAHESWARI') AND ROWNUM = 1), 'Transfer Bank', 9500000, 'pending');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'FAKHRI_RIZQIA') AND ROWNUM = 1), 'Dompet Digital', 1549000, 'pending');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN') AND ROWNUM = 1), 'QRIS', 3950000, 'completed');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI') AND ROWNUM = 1), 'Kartu Kredit', 11500000, 'completed');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'AYESHA_AZALIA') AND ROWNUM = 1), 'Transfer Bank', 5999000, 'completed');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'ABIYYU_RABBANI') AND ROWNUM = 1), 'Dompet Digital', 1899000, 'refunded');
INSERT INTO payments (order_id, payment_method, amount, status) VALUES ((SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_ABIMANYU') AND ROWNUM = 1), 'Transfer Bank', 4500000, 'pending');
COMMIT;

-- ==============================================================================
-- 10. SHIPPING
-- order_id adalah PRIMARY KEY di tabel shipping (1 order = 1 pengiriman)
-- Hanya order yang sudah dibayar (bukan pending/cancelled) yang punya data shipping
-- ==============================================================================
INSERT INTO shipping (order_id, address_id, shipping_method, tracking_number, status, estimated_delivery)
VALUES (
    (SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI') AND ROWNUM = 1),
    (SELECT id FROM addresses WHERE user_id = (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI') AND ROWNUM = 1),
    'JNE REG', 'JNE202406220001', 'delivered', DATE '2026-06-25'
);
INSERT INTO shipping (order_id, address_id, shipping_method, tracking_number, status, estimated_delivery)
VALUES (
    (SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'KALINA_BRILIANI') AND ROWNUM = 1),
    (SELECT id FROM addresses WHERE user_id = (SELECT id FROM users WHERE username = 'KALINA_BRILIANI') AND ROWNUM = 1),
    'SiCepat BEST', 'SCP202406220002', 'in_transit', DATE '2026-06-24'
);
INSERT INTO shipping (order_id, address_id, shipping_method, tracking_number, status, estimated_delivery)
VALUES (
    (SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN') AND ROWNUM = 1),
    (SELECT id FROM addresses WHERE user_id = (SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN') AND ROWNUM = 1),
    'JNE YES', 'JNE202406220003', 'delivered', DATE '2026-06-23'
);
INSERT INTO shipping (order_id, address_id, shipping_method, tracking_number, status, estimated_delivery)
VALUES (
    (SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN') AND ROWNUM = 1),
    (SELECT id FROM addresses WHERE user_id = (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN') AND ROWNUM = 1),
    'AnterAja', 'ANT202406220006', 'delivered', DATE '2026-06-26'
);
INSERT INTO shipping (order_id, address_id, shipping_method, tracking_number, status, estimated_delivery)
VALUES (
    (SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI') AND ROWNUM = 1),
    (SELECT id FROM addresses WHERE user_id = (SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI') AND ROWNUM = 1),
    'JNE REG', 'JNE202406220007', 'in_transit', DATE '2026-06-27'
);
INSERT INTO shipping (order_id, address_id, shipping_method, tracking_number, status, estimated_delivery)
VALUES (
    (SELECT id FROM orders WHERE customer_id = (SELECT id FROM users WHERE username = 'AYESHA_AZALIA') AND ROWNUM = 1),
    (SELECT id FROM addresses WHERE user_id = (SELECT id FROM users WHERE username = 'AYESHA_AZALIA') AND ROWNUM = 1),
    'SiCepat HALU', 'SCP202406220008', 'delivered', DATE '2026-06-24'
);
COMMIT;

-- ==============================================================================
-- 11. REVIEWS (hanya customer yang ordernya 'delivered')
-- ==============================================================================
INSERT INTO reviews (product_id, user_id, rating, "COMMENT") VALUES ((SELECT id FROM products WHERE sku = 'SNY-WH-XM5'), (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI'), 5, 'Suara jernih banget, noise cancelling-nya luar biasa! Sangat worth it.');
INSERT INTO reviews (product_id, user_id, rating, "COMMENT") VALUES ((SELECT id FROM products WHERE sku = 'NIK-DF-M01'), (SELECT id FROM users WHERE username = 'MEYDINA_ELVIYANTI'), 4, 'Kaosnya nyaman dan cepet kering, tapi ukurannya agak besar dari ekspektasi.');
INSERT INTO reviews (product_id, user_id, rating, "COMMENT") VALUES ((SELECT id FROM products WHERE sku = 'ADI-UB-L01'), (SELECT id FROM users WHERE username = 'KALINA_BRILIANI'), 5, 'Paling nyaman yang pernah saya pakai untuk lari pagi. Ringan banget!');
INSERT INTO reviews (product_id, user_id, rating, "COMMENT") VALUES ((SELECT id FROM products WHERE sku = 'SAM-S24-ULT'), (SELECT id FROM users WHERE username = 'MUHAMMAD_RAMADHAN'), 5, 'Kamera 200MP-nya gila, foto siang malam sama-sama tajam. Galaxy AI sangat membantu.');
INSERT INTO reviews (product_id, user_id, rating, "COMMENT") VALUES ((SELECT id FROM products WHERE sku = 'LOG-MX-M3S'), (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN'), 5, 'Mouse terbaik untuk kerja seharian. Scroll wheel magneticnya premium banget.');
INSERT INTO reviews (product_id, user_id, rating, "COMMENT") VALUES ((SELECT id FROM products WHERE sku = 'LOG-GPX-KEY'), (SELECT id FROM users WHERE username = 'JAVA_SETIAWAN'), 4, 'Taktil dan responsif, cocok banget buat coding maupun gaming. Agak berisik tapi seru.');
INSERT INTO reviews (product_id, user_id, rating, "COMMENT") VALUES ((SELECT id FROM products WHERE sku = 'ASU-VB-M14'), (SELECT id FROM users WHERE username = 'DAFA_KHANIFAAZMI'), 4, 'Performa oke untuk kuliah dan multitasking. Layar 14 incinya jernih, baterai awet.');
INSERT INTO reviews (product_id, user_id, rating, "COMMENT") VALUES ((SELECT id FROM products WHERE sku = 'SNY-WH-XM5'), (SELECT id FROM users WHERE username = 'AYESHA_AZALIA'), 5, 'Sudah pakai sebulan, noise cancelling-nya masih konsisten. Recommended banget!');
COMMIT;
