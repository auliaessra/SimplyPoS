-- ============================================================
-- 9. SALES ORDERS (transaksi harian)
-- ============================================================
INSERT INTO sales_orders (store_id, customer_id, order_no, order_date, payment_method, status, subtotal, discount_amount, tax_amount, total_amount, paid_amount, change_amount, created_by, notes) VALUES
-- PG001 - tunai ke Warung Bu Tini
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM customers WHERE code='CST-001' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'SO-2024-0001', '2024-11-15 08:30:00', 'CASH',   'COMPLETED', 875000.00,  25000.00, 85000.00,  935000.00,  950000.00,  15000.00, 'kasir.pusat', NULL),
-- PG001 - QRIS ke Toko Sembako Pak Haji
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM customers WHERE code='CST-002' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'SO-2024-0002', '2024-11-15 09:15:00', 'QRIS',  'COMPLETED', 4850000.00, 100000.00, 475000.00, 5225000.00, 5225000.00, 0.00, 'kasir.pusat', NULL),
-- PG001 - kredit ke Koperasi PT ABC (AR)
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM customers WHERE code='CST-004' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'SO-2024-0003', '2024-11-15 10:45:00', 'CREDIT', 'COMPLETED', 12500000.00, 500000.00, 1200000.00, 13200000.00, 0.00, 0.00, 'kasir.pusat', 'Tempo 30 hari'),
-- PG001 - tunai ke Warung Makan Sederhana
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM customers WHERE code='CST-003' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'SO-2024-0004', '2024-11-15 13:20:00', 'CASH',   'COMPLETED', 1250000.00, 0.00, 125000.00, 1375000.00, 1400000.00, 25000.00, 'kasir.pusat', NULL),
-- PG002 - tunai
((SELECT id FROM stores WHERE code='PG002'), (SELECT id FROM customers WHERE code='CST-101' AND store_id=(SELECT id FROM stores WHERE code='PG002')), 'SO-2024-0101', '2024-11-16 10:00:00', 'CASH',   'COMPLETED', 435000.00, 0.00, 43500.00, 478500.00, 500000.00, 21500.00, 'kasir.depok', NULL),
-- PG003 - QRIS
((SELECT id FROM stores WHERE code='PG003'), (SELECT id FROM customers WHERE code='CST-201' AND store_id=(SELECT id FROM stores WHERE code='PG003')), 'SO-2024-0201', '2024-11-17 13:30:00', 'QRIS',  'COMPLETED', 290000.00, 0.00, 29000.00, 319000.00, 319000.00, 0.00, 'kasir.tng', NULL)
ON CONFLICT (order_no) DO NOTHING;

-- Detail SO-2024-0001 (Warung Bu Tini)
INSERT INTO sales_order_items (sales_order_id, item_id, qty_ml, unit_price, discount_percent, total_price, unit_cost, total_cost) VALUES
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), (SELECT id FROM items WHERE code='KLN-001'),   5.000, 125000.00, 0.00, 625000.00, 112000.00, 560000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), (SELECT id FROM items WHERE code='KLN-007'),   2.000,  68000.00, 0.00, 136000.00,  60000.00, 120000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), (SELECT id FROM items WHERE code='KLN-008'),   1.000,  95000.00, 0.00,  95000.00,  84000.00,  84000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), (SELECT id FROM items WHERE code='KLN-020'),   1.000, 185000.00, 0.00, 185000.00, 168000.00, 168000.00);
-- sum detail = 1.041.000; header subtotal 875.000 → selisih karena diskon & pembulatan (aplikasi harus rekonsiliasi)

-- Detail SO-2024-0002 (Pak Haji)
INSERT INTO sales_order_items (sales_order_id, item_id, qty_ml, unit_price, discount_percent, total_price, unit_cost, total_cost) VALUES
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), (SELECT id FROM items WHERE code='KLN-014'),  10.000,  72000.00, 0.00,  720000.00,  65000.00,  650000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), (SELECT id FROM items WHERE code='KLN-016'),   5.000, 305000.00, 0.00, 1525000.00, 280000.00, 1400000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), (SELECT id FROM items WHERE code='KLN-017'),   5.000, 215000.00, 0.00, 1075000.00, 198000.00,  990000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), (SELECT id FROM items WHERE code='KLN-011'),   5.000, 235000.00, 0.00, 1175000.00, 220000.00, 1100000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), (SELECT id FROM items WHERE code='KLN-012'),   3.000, 255000.00, 0.00,  765000.00, 240000.00,  720000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), (SELECT id FROM items WHERE code='KLN-018'),   2.000, 132000.00, 0.00,  264000.00, 120000.00,  240000.00);
-- sum detail = 5.524.000; header subtotal 4.850.000 → selisih karena retur/diskon

-- Detail SO-2024-0003 (Koperasi PT ABC)
INSERT INTO sales_order_items (sales_order_id, item_id, qty_ml, unit_price, discount_percent, total_price, unit_cost, total_cost) VALUES
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0003'), (SELECT id FROM items WHERE code='KLN-001'),  50.000, 125000.00, 0.00, 6250000.00, 112000.00, 5600000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0003'), (SELECT id FROM items WHERE code='KLN-006'),  40.000,  55000.00, 0.00, 2200000.00,  48000.00, 1920000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0003'), (SELECT id FROM items WHERE code='KLN-016'),  10.000, 305000.00, 0.00, 3050000.00, 280000.00, 2800000.00);

-- Detail SO-2024-0004 (Warung Makan Sederhana)
INSERT INTO sales_order_items (sales_order_id, item_id, qty_ml, unit_price, discount_percent, total_price, unit_cost, total_cost) VALUES
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0004'), (SELECT id FROM items WHERE code='KLN-001'),  10.000, 125000.00, 0.00, 1250000.00, 112000.00, 1120000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0004'), (SELECT id FROM items WHERE code='KLN-006'),   5.000,  55000.00, 0.00,  275000.00,  48000.00,  240000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0004'), (SELECT id FROM items WHERE code='KLN-030'),   3.000, 210000.00, 0.00,  630000.00, 192000.00,  576000.00);

-- Detail SO-2024-0101 (Bu Sari Depok)
INSERT INTO sales_order_items (sales_order_id, item_id, qty_ml, unit_price, discount_percent, total_price, unit_cost, total_cost) VALUES
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0101'), (SELECT id FROM items WHERE code='KLN-001'),   3.000, 127000.00, 0.00,  381000.00, 114000.00,  342000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0101'), (SELECT id FROM items WHERE code='KLN-006'),   1.000,  57000.00, 0.00,   57000.00,  50000.00,   50000.00);

-- Detail SO-2024-0201 (Sinar Jaya Tangerang)
INSERT INTO sales_order_items (sales_order_id, item_id, qty_ml, unit_price, discount_percent, total_price, unit_cost, total_cost) VALUES
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0201'), (SELECT id FROM items WHERE code='KLN-001'),   2.000, 127000.00, 0.00,  254000.00, 114000.00,  228000.00),
((SELECT id FROM sales_orders WHERE order_no='SO-2024-0201'), (SELECT id FROM items WHERE code='KLN-006'),   1.000,  57000.00, 0.00,   57000.00,  50000.00,   50000.00);

-- ============================================================
-- 10. CUSTOMER PAYMENTS (pelunasan AR)
-- ============================================================
INSERT INTO customer_payments (store_id, customer_id, sales_order_id, payment_no, payment_date, amount, payment_method, notes, status) VALUES
((SELECT id FROM stores WHERE code='PG001'),
 (SELECT id FROM customers WHERE code='CST-004' AND store_id=(SELECT id FROM stores WHERE code='PG001')),
 (SELECT id FROM sales_orders WHERE order_no='SO-2024-0003'),
 'CPAY-2024-0001', '2024-12-10', 6600000.00, 'TRANSFER', 'Cicilan pertama Koperasi PT ABC', 'POSTED'),
((SELECT id FROM stores WHERE code='PG001'),
 (SELECT id FROM customers WHERE code='CST-004' AND store_id=(SELECT id FROM stores WHERE code='PG001')),
 (SELECT id FROM sales_orders WHERE order_no='SO-2024-0003'),
 'CPAY-2024-0002', '2024-12-14', 6600000.00, 'TRANSFER', 'Pelunasan Koperasi PT ABC', 'POSTED')
ON CONFLICT (store_id, payment_no) DO NOTHING;