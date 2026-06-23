-- ==============================================================================
-- 1. PEMBUATAN KATEGORI SPESIFIK (1 ID = 1 Jenis Barang, Tanpa "&")
-- ==============================================================================
INSERT INTO categories (name, description) VALUES ('Sepatu Lari', 'Sepatu khusus untuk olahraga lari dan atletik.');
INSERT INTO categories (name, description) VALUES ('Jaket Olahraga', 'Pakaian luar hangat untuk aktivitas olahraga.');
INSERT INTO categories (name, description) VALUES ('Sepatu Sneakers', 'Sepatu kasual bergaya untuk penggunaan sehari-hari.');
INSERT INTO categories (name, description) VALUES ('Kaos Olahraga', 'Pakaian olahraga dengan bahan sejuk menyerap keringat.');
INSERT INTO categories (name, description) VALUES ('Ponsel Pintar', 'Perangkat telepon genggam pintar seluler terbaru.');
INSERT INTO categories (name, description) VALUES ('Televisi Cerdas', 'Layar televisi digital interaktif dengan koneksi internet.');
INSERT INTO categories (name, description) VALUES ('Laptop Profesional', 'Komputer jinjing performa tinggi untuk kreator dan bisnis.');
INSERT INTO categories (name, description) VALUES ('Konsol Game', 'Perangkat keras khusus untuk memainkan video game.');
INSERT INTO categories (name, description) VALUES ('Headphone Audio', 'Perangkat audio dengar telinga berkualitas tinggi.');
INSERT INTO categories (name, description) VALUES ('Laptop Kuliah', 'Komputer jinjing portabel efisien untuk mahasiswa.');
INSERT INTO categories (name, description) VALUES ('Pembersih Otomatis', 'Perangkat robot pembersih lantai otomatis.');
INSERT INTO categories (name, description) VALUES ('Tas Olahraga', 'Tas besar kuat untuk membawa kelengkapan gym.');
INSERT INTO categories (name, description) VALUES ('Mouse Komputer', 'Alat penunjuk navigasi kursor komputer.');
INSERT INTO categories (name, description) VALUES ('Keyboard Mekanikal', 'Papan ketik dengan switch mekanik responsif.');
INSERT INTO categories (name, description) VALUES ('Pendingin Ruangan', 'Sistem pengondisi suhu udara ruangan.');
INSERT INTO categories (name, description) VALUES ('Kamera Mirrorless', 'Kamera digital tanpa cermin untuk fotografi profesional.');
COMMIT;

-- ==============================================================================
-- 2. PENYUNTIKAN 20 PRODUK SESUAI KATEGORI BARU YANG SPESIFIK
-- ==============================================================================

-- VENDOR: ADIDAS
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Sepatu Lari'), (SELECT id FROM users WHERE username = 'ADIDAS_OFFICIAL'), 'Adidas Ultraboost Light', 'Sepatu lari teringan dengan bantalan responsif maksimal.', 'ADI-UB-L01', 3300000, 50);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Jaket Olahraga'), (SELECT id FROM users WHERE username = 'ADIDAS_OFFICIAL'), 'Adidas Tiro 23 Track Jacket', 'Jaket olahraga klasik untuk pemanasan atau gaya kasual.', 'ADI-TR-J23', 1200000, 30);

-- VENDOR: NIKE
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Sepatu Sneakers'), (SELECT id FROM users WHERE username = 'NIKE_OFFICIAL'), 'Nike Air Force 1 07', 'Sneakers legendaris bergaya klasik dengan sol tebal.', 'NIK-AF1-07', 1549000, 100);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Kaos Olahraga'), (SELECT id FROM users WHERE username = 'NIKE_OFFICIAL'), 'Nike Dri-FIT Miler', 'Kaos lari pria yang menyerap keringat dan anti gerah.', 'NIK-DF-M01', 499000, 80);

-- VENDOR: SAMSUNG
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Ponsel Pintar'), (SELECT id FROM users WHERE username = 'SAMSUNG_OFFICIAL'), 'Samsung Galaxy S24 Ultra', 'Smartphone flagship dengan fitur Galaxy AI dan kamera 200MP.', 'SAM-S24-ULT', 21999000, 20);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Televisi Cerdas'), (SELECT id FROM users WHERE username = 'SAMSUNG_OFFICIAL'), 'Samsung Smart TV Neo QLED 4K 55"', 'Smart TV dengan kecerahan sempurna dan bezel sangat tipis.', 'SAM-TV-Q55', 15500000, 15);

-- VENDOR: APPLE
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Ponsel Pintar'), (SELECT id FROM users WHERE username = 'APPLE_OFFICIAL'), 'iPhone 15 Pro 256GB', 'Desain titanium aerospace-grade dengan chip A17 Pro.', 'APP-IP15-P256', 20999000, 25);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Laptop Profesional'), (SELECT id FROM users WHERE username = 'APPLE_OFFICIAL'), 'MacBook Pro M3 14"', 'Laptop profesional yang super cepat untuk kreator konten.', 'APP-MBP-M314', 28999000, 10);

-- VENDOR: SONY
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Konsol Game'), (SELECT id FROM users WHERE username = 'SONY_OFFICIAL'), 'Sony PlayStation 5 Disc Edition', 'Konsol game generasi terbaru dengan grafis memukau.', 'SNY-PS5-DSC', 9500000, 40);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Headphone Audio'), (SELECT id FROM users WHERE username = 'SONY_OFFICIAL'), 'Sony WH-1000XM5', 'Headphone Noise Cancelling terbaik dengan suara jernih.', 'SNY-WH-XM5', 5999000, 35);

-- VENDOR: ASUS
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Laptop Profesional'), (SELECT id FROM users WHERE username = 'ASUS_OFFICIAL'), 'Asus ROG Zephyrus G14', 'Laptop gaming 14 inci paling kuat dengan layar OLED mewah.', 'ASU-ROG-G14', 32000000, 8);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Laptop Kuliah'), (SELECT id FROM users WHERE username = 'ASUS_OFFICIAL'), 'Asus Vivobook M1405YA', 'Laptop handal untuk mahasiswa dengan performa harian ngebut.', 'ASU-VB-M14', 11500000, 15);

-- VENDOR: XIAOMI
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Ponsel Pintar'), (SELECT id FROM users WHERE username = 'XIAOMI_OFFICIAL'), 'Xiaomi 14', 'Flagship compact dengan lensa kamera Leica bawaan asli.', 'XIA-14-256', 11999000, 45);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Pembersih Otomatis'), (SELECT id FROM users WHERE username = 'XIAOMI_OFFICIAL'), 'Xiaomi Robot Vacuum S10', 'Robot pembersih rumah cerdas dengan pemetaan laser pintar.', 'XIA-RVC-S10', 3200000, 20);

-- VENDOR: PUMA
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Sepatu Sneakers'), (SELECT id FROM users WHERE username = 'PUMA_OFFICIAL'), 'Puma Suede Classic', 'Sepatu kasual dengan desain ikonik tak lekang waktu.', 'PUM-SUD-C01', 1299000, 60);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Tas Olahraga'), (SELECT id FROM users WHERE username = 'PUMA_OFFICIAL'), 'Puma Challenger Duffel Bag', 'Tas olahraga luas dan kuat untuk membawa pakaian ke gym.', 'PUM-CH-BAG', 699000, 50);

-- VENDOR: LOGITECH
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Mouse Komputer'), (SELECT id FROM users WHERE username = 'LOGITECH_OFFICIAL'), 'Logitech MX Master 3S', 'Mouse nirkabel ergonomis terbaik untuk produktivitas kerja.', 'LOG-MX-M3S', 1850000, 30);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Keyboard Mekanikal'), (SELECT id FROM users WHERE username = 'LOGITECH_OFFICIAL'), 'Logitech G Pro X Mechanical', 'Keyboard gaming pro-grade dengan switch mekanikal presisi.', 'LOG-GPX-KEY', 2100000, 25);

-- VENDOR: PANASONIC
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Pendingin Ruangan'), (SELECT id FROM users WHERE username = 'PANASONIC_OFFICIAL'), 'Panasonic AC Inverter 1 PK', 'AC hemat energi dengan teknologi nanoe-X anti virus udara.', 'PAN-AC-INV1', 4500000, 10);
INSERT INTO products (category_id, vendor_id, name, description, sku, price, stock_quantity) VALUES 
((SELECT id FROM categories WHERE name = 'Kamera Mirrorless'), (SELECT id FROM users WHERE username = 'PANASONIC_OFFICIAL'), 'Lumix G85 Mirrorless 4K', 'Kamera tangguh untuk foto dan rekaman video profesional.', 'PAN-LUM-G85', 9900000, 12);

COMMIT;