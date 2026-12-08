-- ============================================================
-- SAMPLE DATA: GROSIR KELONTONG HARIAN
-- Kompatibel dengan skema Simply PoS V1–V13
-- Konvensi qty_ml: 1 unit = 1.000 (mis. 10 dus = 10.000)
-- ============================================================

-- ============================================================
-- 1. STORES
-- ============================================================
INSERT INTO stores (code, name, address, phone, email, manager_name, is_active) VALUES
('PG001', 'Grosir Kelontong Berkah - Pusat',  'Jl. Raya Grosir No. 88, Bekasi',        '021-8801001', 'pusat@berkahgrosir.id',  'H. Ahmad Fauzi',  TRUE),
('PG002', 'Grosir Kelontong Berkah - Depok',  'Jl. Margonda No. 45, Depok',            '021-8802002', 'depok@berkahgrosir.id',  'Rina Marlina',    TRUE),
('PG003', 'Grosir Kelontong Berkah - Tangerang','Jl. Raya Serpong No. 12, Tangerang',  '021-8803003', 'tng@berkahgrosir.id',    'Dedi Kurniawan',  TRUE)
ON CONFLICT (code) DO NOTHING;

-- Perbaiki user dari V1 yang store_id-nya NULL (karena cari 'PG001')
UPDATE users SET store_id = (SELECT id FROM stores WHERE code = 'PG001')
WHERE store_id IS NULL AND username IN ('admin', 'cashier', 'staff');

-- ============================================================
-- 2. USERS tambahan (kasir & admin per cabang)
-- ============================================================
INSERT INTO users (store_id, username, password, full_name, email, phone, role, status) VALUES
((SELECT id FROM stores WHERE code='PG001'), 'kasir.pusat', '$2a$12$bRROK0/rnTWSh6as52Gb8uzJLwp4MBLE6lTCXo.k8/l20uxHgfPJW', 'Kasir Pusat',    'kasir.pusat@berkahgrosir.id', '0812-1000-0001', 'CASHIER', 'ACTIVE'),
((SELECT id FROM stores WHERE code='PG002'), 'admin.depok', '$2a$12$bRROK0/rnTWSh6as52Gb8uzJLwp4MBLE6lTCXo.k8/l20uxHgfPJW', 'Admin Depok',    'admin.depok@berkahgrosir.id', '0812-1000-0002', 'ADMIN',   'ACTIVE'),
((SELECT id FROM stores WHERE code='PG002'), 'kasir.depok', '$2a$12$bRROK0/rnTWSh6as52Gb8uzJLwp4MBLE6lTCXo.k8/l20uxHgfPJW', 'Kasir Depok',    'kasir.depok@berkahgrosir.id', '0812-1000-0003', 'CASHIER', 'ACTIVE'),
((SELECT id FROM stores WHERE code='PG003'), 'admin.tng',   '$2a$12$bRROK0/rnTWSh6as52Gb8uzJLwp4MBLE6lTCXo.k8/l20uxHgfPJW', 'Admin Tangerang','admin.tng@berkahgrosir.id',   '0812-1000-0004', 'ADMIN',   'ACTIVE'),
((SELECT id FROM stores WHERE code='PG003'), 'kasir.tng',   '$2a$12$bRROK0/rnTWSh6as52Gb8uzJLwp4MBLE6lTCXo.k8/l20uxHgfPJW', 'Kasir Tangerang','kasir.tng@berkahgrosir.id',   '0812-1000-0005', 'CASHIER', 'ACTIVE')
ON CONFLICT (username) DO NOTHING;

-- ============================================================
-- 3. ITEMS (kelontong, unit PCS/BOX/PACK/KG/GR/BTL)
-- ============================================================
INSERT INTO items (code, name, unit, unit_id, description, barcode, is_active) VALUES
-- Makanan Instan
('KLN-001', 'Indomie Mi Goreng Spesial (dus 40)',      'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Mi instan goreng spesial isi 40 bungkus per dus', '8991001000011', TRUE),
('KLN-002', 'Indomie Soto Ayam (dus 40)',              'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Mi instan soto ayam isi 40 bungkus per dus',      '8991001000028', TRUE),
('KLN-003', 'Mie Sedaap Goreng (dus 40)',              'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Mi instan goreng isi 40 bungkus per dus',         '8991001000035', TRUE),
('KLN-004', 'Sarden ABC 155g (dus 24)',                'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Sarden kaleng isi 24 per dus',                    '8991001000042', TRUE),
('KLN-005', 'Kornet Pronas 198g (dus 24)',             'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Kornet kaleng isi 24 per dus',                    '8991001000059', TRUE),
-- Minuman
('KLN-006', 'Aqua Botol 600ml (dus 24)',               'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Air mineral botol isi 24 per dus',                '8991001000066', TRUE),
('KLN-007', 'Teh Pucuk Harum 350ml (dus 24)',          'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Teh kemasan isi 24 per dus',                      '8991001000073', TRUE),
('KLN-008', 'Coca-Cola 390ml (dus 24)',                'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Minuman bersoda isi 24 per dus',                  '8991001000080', TRUE),
('KLN-009', 'Kapal Api Special 165g (dus 24)',         'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Kopi bubuk sachet isi 24 per dus',                '8991001000097', TRUE),
('KLN-010', 'Good Day Cappuccino 20s (dus 12)',        'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Kopi instan sachet isi 12 per dus',               '8991001000103', TRUE),
-- Rokok (slop = 10 bungkus, dihitung PCS)
('KLN-011', 'Gudang Garam Surya 16 (slop)',            'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Rokok kretek isi 10 bungkus per slop',            '8991001000110', TRUE),
('KLN-012', 'Sampoerna Mild 16 (slop)',                'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Rokok mild isi 10 bungkus per slop',              '8991001000127', TRUE),
('KLN-013', 'Djarum Super 12 (slop)',                  'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Rokok kretek isi 10 bungkus per slop',            '8991001000134', TRUE),
-- Sembako
('KLN-014', 'Beras Pandan Wangi 5kg (karung)',         'PACK', (SELECT id FROM units WHERE code='PACK'), 'Beras premium kemasan 5kg',                       '8991001000141', TRUE),
('KLN-015', 'Beras IR64 25kg (karung)',                'PACK', (SELECT id FROM units WHERE code='PACK'), 'Beras medium kemasan 25kg',                       '8991001000158', TRUE),
('KLN-016', 'Gula Pasir Gulaku 1kg (dus 20)',          'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Gula pasir kemasan 1kg isi 20 per dus',           '8991001000165', TRUE),
('KLN-017', 'Minyak Goreng Bimoli 2L (dus 6)',         'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Minyak goreng kemasan 2L isi 6 per dus',          '8991001000172', TRUE),
('KLN-018', 'Tepung Segitiga Biru 1kg (dus 10)',       'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Tepung terigu kemasan 1kg isi 10 per dus',        '8991001000189', TRUE),
('KLN-019', 'Telur Ayam Negeri (kg)',                  'KG',   (SELECT id FROM units WHERE code='KG'),   'Telur ayam segar dijual per kg',                  '8991001000196', TRUE),
-- Perawatan Tubuh
('KLN-020', 'Lifebuoy Sabun Batang 75g (dus 48)',      'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Sabun batang isi 48 per dus',                     '8991001000202', TRUE),
('KLN-021', 'Pantene Shampoo 170ml (dus 12)',          'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Sampo kemasan isi 12 per dus',                    '8991001000219', TRUE),
('KLN-022', 'Pepsodent 190g (dus 24)',                 'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Pasta gigi isi 24 per dus',                       '8991001000226', TRUE),
-- Rumah Tangga
('KLN-023', 'Rinso Anti Noda 770g (dus 12)',           'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Deterjen bubuk isi 12 per dus',                   '8991001000233', TRUE),
('KLN-024', 'So Klin Pewangi 800ml (dus 12)',          'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Pewangi pakaian isi 12 per dus',                  '8991001000240', TRUE),
-- Bayi & Anak
('KLN-025', 'SGM 1+ 900g (dus 6)',                     'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Susu pertumbuhan isi 6 per dus',                  '8991001000257', TRUE),
('KLN-026', 'MamyPoko Pants L 30s (dus 4)',            'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Popok bayi isi 4 per dus',                        '8991001000264', TRUE),
-- Snack & Biskuit
('KLN-027', 'Chitato Sapi Panggang 68g (dus 24)',      'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Keripik kentang isi 24 per dus',                  '8991001000271', TRUE),
('KLN-028', 'Oreo Original 133g (dus 24)',             'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Biskuit oreo isi 24 per dus',                     '8991001000288', TRUE),
('KLN-029', 'Taro Net Seaweed 70g (dus 24)',           'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Snack taro isi 24 per dus',                       '8991001000295', TRUE),
-- Bumbu
('KLN-030', 'Kecap Bango 520ml (dus 12)',              'PCS',  (SELECT id FROM units WHERE code='PCS'),  'Kecap manis isi 12 per dus',                      '8991001000301', TRUE)
ON CONFLICT (code) DO NOTHING;

-- ============================================================
-- 4. ITEM STORE PRICES (harga & stok per cabang)
-- ============================================================
-- PG001 (Pusat): stok besar, harga beli grosir
INSERT INTO item_store_prices (item_id, store_id, buy_price, sell_price, stock_qty_ml, min_stock_ml)
SELECT i.id, (SELECT id FROM stores WHERE code='PG001'), v.buy, v.sell, v.stok, v.min
FROM (VALUES
  ('KLN-001', 112000.00, 125000.00,  500.000,  50.000),
  ('KLN-002', 110000.00, 123000.00,  500.000,  50.000),
  ('KLN-003', 108000.00, 120000.00,  400.000,  50.000),
  ('KLN-004', 168000.00, 185000.00,  200.000,  20.000),
  ('KLN-005', 240000.00, 265000.00,  150.000,  20.000),
  ('KLN-006',  48000.00,  55000.00, 1000.000, 100.000),
  ('KLN-007',  60000.00,  68000.00,  800.000, 100.000),
  ('KLN-008',  84000.00,  95000.00,  600.000,  50.000),
  ('KLN-009', 192000.00, 210000.00,  300.000,  30.000),
  ('KLN-010', 132000.00, 148000.00,  300.000,  30.000),
  ('KLN-011', 220000.00, 235000.00,  500.000, 100.000),
  ('KLN-012', 240000.00, 255000.00,  500.000, 100.000),
  ('KLN-013', 210000.00, 225000.00,  300.000,  50.000),
  ('KLN-014',  65000.00,  72000.00, 1000.000, 100.000),
  ('KLN-015', 280000.00, 305000.00,  200.000,  20.000),
  ('KLN-016', 280000.00, 305000.00,  400.000,  40.000),
  ('KLN-017', 198000.00, 215000.00,  300.000,  30.000),
  ('KLN-018', 120000.00, 132000.00,  200.000,  20.000),
  ('KLN-019',  26000.00,  28000.00,  500.000,  50.000),
  ('KLN-020', 168000.00, 185000.00,  300.000,  30.000),
  ('KLN-021', 276000.00, 300000.00,  120.000,  20.000),
  ('KLN-022', 168000.00, 185000.00,  240.000,  24.000),
  ('KLN-023', 252000.00, 275000.00,  180.000,  24.000),
  ('KLN-024', 180000.00, 198000.00,  180.000,  24.000),
  ('KLN-025', 330000.00, 358000.00,   60.000,  12.000),
  ('KLN-026', 280000.00, 305000.00,   40.000,   8.000),
  ('KLN-027', 192000.00, 210000.00,  240.000,  24.000),
  ('KLN-028', 168000.00, 185000.00,  240.000,  24.000),
  ('KLN-029', 156000.00, 172000.00,  240.000,  24.000),
  ('KLN-030', 192000.00, 210000.00,  120.000,  12.000)
) AS v(code, buy, sell, stok, min)
JOIN items i ON i.code = v.code
ON CONFLICT (item_id, store_id) DO NOTHING;

-- PG002 (Depok): stok menengah
INSERT INTO item_store_prices (item_id, store_id, buy_price, sell_price, stock_qty_ml, min_stock_ml)
SELECT i.id, (SELECT id FROM stores WHERE code='PG002'), v.buy, v.sell, v.stok, v.min
FROM (VALUES
  ('KLN-001', 114000.00, 127000.00, 200.000,  30.000),
  ('KLN-002', 112000.00, 125000.00, 200.000,  30.000),
  ('KLN-003', 110000.00, 122000.00, 150.000,  30.000),
  ('KLN-004', 170000.00, 187000.00,  80.000,  10.000),
  ('KLN-005', 242000.00, 267000.00,  60.000,  10.000),
  ('KLN-006',  50000.00,  57000.00, 400.000,  50.000),
  ('KLN-007',  62000.00,  70000.00, 300.000,  50.000),
  ('KLN-008',  86000.00,  97000.00, 250.000,  30.000),
  ('KLN-009', 194000.00, 212000.00, 120.000,  20.000),
  ('KLN-010', 134000.00, 150000.00, 120.000,  20.000),
  ('KLN-011', 222000.00, 237000.00, 200.000,  50.000),
  ('KLN-012', 242000.00, 257000.00, 200.000,  50.000),
  ('KLN-013', 212000.00, 227000.00, 150.000,  30.000),
  ('KLN-014',  67000.00,  74000.00, 400.000,  50.000),
  ('KLN-015', 282000.00, 307000.00, 100.000,  10.000),
  ('KLN-016', 282000.00, 307000.00, 200.000,  30.000),
  ('KLN-017', 200000.00, 217000.00, 150.000,  20.000),
  ('KLN-018', 122000.00, 134000.00, 100.000,  15.000),
  ('KLN-019',  27000.00,  29000.00, 200.000,  30.000),
  ('KLN-020', 170000.00, 187000.00, 150.000,  20.000),
  ('KLN-021', 278000.00, 302000.00,  60.000,  12.000),
  ('KLN-022', 170000.00, 187000.00, 120.000,  15.000),
  ('KLN-023', 254000.00, 277000.00,  90.000,  15.000),
  ('KLN-024', 182000.00, 200000.00,  90.000,  15.000),
  ('KLN-025', 332000.00, 360000.00,  30.000,   6.000),
  ('KLN-026', 282000.00, 307000.00,  20.000,   4.000),
  ('KLN-027', 194000.00, 212000.00, 120.000,  15.000),
  ('KLN-028', 170000.00, 187000.00, 120.000,  15.000),
  ('KLN-029', 158000.00, 174000.00, 120.000,  15.000),
  ('KLN-030', 194000.00, 212000.00,  60.000,  10.000)
) AS v(code, buy, sell, stok, min)
JOIN items i ON i.code = v.code
ON CONFLICT (item_id, store_id) DO NOTHING;

-- PG003 (Tangerang): stok kecil (cabang baru)
INSERT INTO item_store_prices (item_id, store_id, buy_price, sell_price, stock_qty_ml, min_stock_ml)
SELECT i.id, (SELECT id FROM stores WHERE code='PG003'), v.buy, v.sell, v.stok, v.min
FROM (VALUES
  ('KLN-001', 114000.00, 127000.00,  80.000,  20.000),
  ('KLN-002', 112000.00, 125000.00,  80.000,  20.000),
  ('KLN-003', 110000.00, 122000.00,  60.000,  20.000),
  ('KLN-004', 170000.00, 187000.00,  30.000,   5.000),
  ('KLN-005', 242000.00, 267000.00,  20.000,   5.000),
  ('KLN-006',  50000.00,  57000.00, 150.000,  30.000),
  ('KLN-007',  62000.00,  70000.00, 120.000,  30.000),
  ('KLN-008',  86000.00,  97000.00, 100.000,  20.000),
  ('KLN-009', 194000.00, 212000.00,  50.000,  10.000),
  ('KLN-010', 134000.00, 150000.00,  50.000,  10.000),
  ('KLN-011', 222000.00, 237000.00,  80.000,  20.000),
  ('KLN-012', 242000.00, 257000.00,  80.000,  20.000),
  ('KLN-013', 212000.00, 227000.00,  60.000,  20.000),
  ('KLN-014',  67000.00,  74000.00, 150.000,  30.000),
  ('KLN-015', 282000.00, 307000.00,  40.000,  10.000),
  ('KLN-016', 282000.00, 307000.00,  80.000,  20.000),
  ('KLN-017', 200000.00, 217000.00,  60.000,  15.000),
  ('KLN-018', 122000.00, 134000.00,  40.000,  10.000),
  ('KLN-019',  27000.00,  29000.00, 100.000,  20.000),
  ('KLN-020', 170000.00, 187000.00,  60.000,  15.000),
  ('KLN-021', 278000.00, 302000.00,  24.000,   6.000),
  ('KLN-022', 170000.00, 187000.00,  48.000,  10.000),
  ('KLN-023', 254000.00, 277000.00,  36.000,  10.000),
  ('KLN-024', 182000.00, 200000.00,  36.000,  10.000),
  ('KLN-025', 332000.00, 360000.00,  12.000,   3.000),
  ('KLN-026', 282000.00, 307000.00,   8.000,   2.000),
  ('KLN-027', 194000.00, 212000.00,  48.000,  10.000),
  ('KLN-028', 170000.00, 187000.00,  48.000,  10.000),
  ('KLN-029', 158000.00, 174000.00,  48.000,  10.000),
  ('KLN-030', 194000.00, 212000.00,  24.000,   6.000)
) AS v(code, buy, sell, stok, min)
JOIN items i ON i.code = v.code
ON CONFLICT (item_id, store_id) DO NOTHING;

-- ============================================================
-- 5. VENDORS (supplier grosir, per store)
-- ============================================================
INSERT INTO vendors (store_id, code, name, phone, email, address, is_active) VALUES
((SELECT id FROM stores WHERE code='PG001'), 'VND-001', 'PT Indofood CBP Sukses Makmur', '021-57958822', 'sales@indofood.co.id',    'Jl. Sudirman Kav. 76-78, Jakarta',  TRUE),
((SELECT id FROM stores WHERE code='PG001'), 'VND-002', 'PT Unilever Indonesia',         '021-80827000', 'order@unilever.co.id',    'Jl. BSD Boulevard Barat, Tangerang', TRUE),
((SELECT id FROM stores WHERE code='PG001'), 'VND-003', 'PT Mayora Indah',               '021-68512000', 'sales@mayora.co.id',      'Jl. Daan Mogot Km. 18, Tangerang',   TRUE),
((SELECT id FROM stores WHERE code='PG001'), 'VND-004', 'PT Wings Food',                 '031-8971234',  'order@wingsfood.co.id',   'Jl. Raya Surabaya-Malang Km. 32',    TRUE),
((SELECT id FROM stores WHERE code='PG001'), 'VND-005', 'CV Sumber Rejeki (Rokok)',      '021-5556789',  'sumberrejeki@email.com',  'Jl. Pasar Baru No. 45, Jakarta',     TRUE),
((SELECT id FROM stores WHERE code='PG002'), 'VND-101', 'PT Indofood CBP Sukses Makmur', '021-57958822', 'sales@indofood.co.id',    'Jl. Sudirman Kav. 76-78, Jakarta',  TRUE),
((SELECT id FROM stores WHERE code='PG002'), 'VND-102', 'PT Unilever Indonesia',         '021-80827000', 'order@unilever.co.id',    'Jl. BSD Boulevard Barat, Tangerang', TRUE),
((SELECT id FROM stores WHERE code='PG003'), 'VND-201', 'PT Indofood CBP Sukses Makmur', '021-57958822', 'sales@indofood.co.id',    'Jl. Sudirman Kav. 76-78, Jakarta',  TRUE),
((SELECT id FROM stores WHERE code='PG003'), 'VND-202', 'PT Wings Food',                 '031-8971234',  'order@wingsfood.co.id',   'Jl. Raya Surabaya-Malang Km. 32',    TRUE)
ON CONFLICT (store_id, code) DO NOTHING;

-- ============================================================
-- 6. CUSTOMERS (warung/toko langganan, per store)
-- ============================================================
INSERT INTO customers (store_id, code, name, phone, email, address, is_active) VALUES
((SELECT id FROM stores WHERE code='PG001'), 'CST-001', 'Warung Bu Tini',                '0812-3000-0001', 'tini@email.com',        'Jl. Melati No. 12, Bekasi',      TRUE),
((SELECT id FROM stores WHERE code='PG001'), 'CST-002', 'Toko Sembako Pak Haji',         '0813-3000-0002', 'haji@email.com',        'Jl. Pasar Baru No. 8, Bekasi',   TRUE),
((SELECT id FROM stores WHERE code='PG001'), 'CST-003', 'Warung Makan Sederhana',        '0857-3000-0003', 'sederhana@email.com',   'Jl. Raya Bekasi Km. 17',         TRUE),
((SELECT id FROM stores WHERE code='PG001'), 'CST-004', 'Koperasi Karyawan PT ABC',      '021-5551234',    'koperasi@abc.co.id',    'Jl. Industri No. 5, Pulo Gadung',TRUE),
((SELECT id FROM stores WHERE code='PG002'), 'CST-101', 'Toko Kelontong Bu Sari',        '0819-3000-0101', 'sari@email.com',        'Jl. Kenanga No. 3, Depok',       TRUE),
((SELECT id FROM stores WHERE code='PG002'), 'CST-102', 'Warung Kopi Bang Jago',         '0852-3000-0102', 'jago@email.com',        'Jl. Pahlawan No. 45, Depok',     TRUE),
((SELECT id FROM stores WHERE code='PG003'), 'CST-201', 'Minimarket Sinar Jaya',         '0813-3000-0201', 'sinarjaya@email.com',   'Jl. Raya Serpong No. 20',        TRUE),
((SELECT id FROM stores WHERE code='PG003'), 'CST-202', 'Kantin Sekolah SDN 05',         '0812-3000-0202', 'sdn05@email.com',       'Jl. Pendidikan No. 10, Tangerang',TRUE)
ON CONFLICT (store_id, code) DO NOTHING;