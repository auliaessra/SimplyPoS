-- ============================================================
-- 11. VENDOR LEDGERS (AP)
-- ============================================================
INSERT INTO vendor_ledgers (store_id, vendor_id, document_type, document_no, document_id, transaction_date, amount, balance, description) VALUES
-- PI-2024-0001: AP naik
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-001' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'INVOICE', 'PI-2024-0001', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), '2024-11-05', 13875000.00, 13875000.00, 'Invoice Indofood'),
-- Pembayaran PI-2024-0001: AP turun
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-001' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'PAYMENT', 'VPAY-2024-0001', NULL, '2024-12-01', -13875000.00, 0.00, 'Pelunasan PI-2024-0001'),
-- PI-2024-0002: AP naik
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-002' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'INVOICE', 'PI-2024-0002', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0002'), '2024-11-08', 16650000.00, 16650000.00, 'Invoice Unilever'),
-- Pembayaran sebagian PI-2024-0002
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-002' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'PAYMENT', 'VPAY-2024-0002', NULL, '2024-11-20', -8000000.00, 8650000.00, 'Pembayaran sebagian Unilever'),
-- PI-2024-0003: AP naik
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-003' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'INVOICE', 'PI-2024-0003', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0003'), '2024-11-14', 10878000.00, 10878000.00, 'Invoice Mayora'),
-- Pelunasan PI-2024-0003
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-003' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'PAYMENT', 'VPAY-2024-0003', NULL, '2024-11-24', -10878000.00, 0.00, 'Pelunasan Mayora'),
-- PI-2024-0004: AP naik (belum dibayar)
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-004' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'INVOICE', 'PI-2024-0004', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0004'), '2024-11-16', 7548000.00, 7548000.00, 'Invoice Wings'),
-- PI-2024-0101 (Depok): AP naik
((SELECT id FROM stores WHERE code='PG002'), (SELECT id FROM vendors WHERE code='VND-101' AND store_id=(SELECT id FROM stores WHERE code='PG002')), 'INVOICE', 'PI-2024-0101', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0101'), '2024-11-07', 4995000.00, 4995000.00, 'Invoice Depok'),
-- Pelunasan PI-2024-0101
((SELECT id FROM stores WHERE code='PG002'), (SELECT id FROM vendors WHERE code='VND-101' AND store_id=(SELECT id FROM stores WHERE code='PG002')), 'PAYMENT', 'VPAY-2024-0101', NULL, '2024-11-20', -4995000.00, 0.00, 'Pelunasan Depok'),
-- PI-2024-0201 (Tangerang): AP naik
((SELECT id FROM stores WHERE code='PG003'), (SELECT id FROM vendors WHERE code='VND-201' AND store_id=(SELECT id FROM stores WHERE code='PG003')), 'INVOICE', 'PI-2024-0201', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0201'), '2024-11-12', 3108000.00, 3108000.00, 'Invoice Tangerang');

-- ============================================================
-- 12. ITEM LEDGERS (Inventory Movement)
-- ============================================================
-- Masuk dari PI-2024-0001 (KLN-001, 50 dus)
INSERT INTO item_ledgers (store_id, item_id, document_type, document_no, document_id, transaction_date, qty_ml, unit_cost, total_cost, balance_qty_ml, description) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-001'), 'PURCHASE', 'PI-2024-0001', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), '2024-11-05',  50.000, 112000.00, 5600000.00,  50.000, 'Pembelian Indofood'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-002'), 'PURCHASE', 'PI-2024-0001', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), '2024-11-05',  30.000, 110000.00, 3300000.00,  30.000, 'Pembelian Indofood'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-003'), 'PURCHASE', 'PI-2024-0001', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), '2024-11-05',  30.000, 108000.00, 3240000.00,  30.000, 'Pembelian Indofood');

-- Keluar dari SO-2024-0001 (KLN-001, 5 dus)
INSERT INTO item_ledgers (store_id, item_id, document_type, document_no, document_id, transaction_date, qty_ml, unit_cost, total_cost, balance_qty_ml, description) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-001'), 'SALE', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15',  -5.000, 112000.00, -560000.00,  45.000, 'Penjualan Warung Bu Tini'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-007'), 'SALE', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15',  -2.000,  60000.00, -120000.00, 798.000, 'Penjualan Warung Bu Tini'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-008'), 'SALE', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15',  -1.000,  84000.00,  -84000.00, 599.000, 'Penjualan Warung Bu Tini'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-020'), 'SALE', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15',  -1.000, 168000.00, -168000.00, 299.000, 'Penjualan Warung Bu Tini');

-- Keluar dari SO-2024-0002 (Pak Haji)
INSERT INTO item_ledgers (store_id, item_id, document_type, document_no, document_id, transaction_date, qty_ml, unit_cost, total_cost, balance_qty_ml, description) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-014'), 'SALE', 'SO-2024-0002', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), '2024-11-15', -10.000,  65000.00, -650000.00, 990.000, 'Penjualan Pak Haji'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-016'), 'SALE', 'SO-2024-0002', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), '2024-11-15',  -5.000, 280000.00, -1400000.00, 395.000, 'Penjualan Pak Haji'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-017'), 'SALE', 'SO-2024-0002', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), '2024-11-15',  -5.000, 198000.00, -990000.00, 295.000, 'Penjualan Pak Haji'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-011'), 'SALE', 'SO-2024-0002', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), '2024-11-15',  -5.000, 220000.00, -1100000.00, 495.000, 'Penjualan Pak Haji'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-012'), 'SALE', 'SO-2024-0002', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), '2024-11-15',  -3.000, 240000.00, -720000.00, 497.000, 'Penjualan Pak Haji'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM items WHERE code='KLN-018'), 'SALE', 'SO-2024-0002', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0002'), '2024-11-15',  -2.000, 120000.00, -240000.00, 198.000, 'Penjualan Pak Haji');

-- Masuk dari PI-2024-0201 (Tangerang) & keluar dari SO-2024-0201
INSERT INTO item_ledgers (store_id, item_id, document_type, document_no, document_id, transaction_date, qty_ml, unit_cost, total_cost, balance_qty_ml, description) VALUES
((SELECT id FROM stores WHERE code='PG003'), (SELECT id FROM items WHERE code='KLN-001'), 'PURCHASE', 'PI-2024-0201', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0201'), '2024-11-12',  10.000, 114000.00, 1140000.00, 10.000, 'Pembelian awal Tangerang'),
((SELECT id FROM stores WHERE code='PG003'), (SELECT id FROM items WHERE code='KLN-001'), 'SALE',     'SO-2024-0201', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0201'), '2024-11-17',  -2.000, 114000.00, -228000.00,  8.000, 'Penjualan Sinar Jaya');

-- ============================================================
-- 13. GENERAL LEDGER (Double-Entry)
-- ============================================================
-- PI-2024-0001: Persediaan + PPN Masukan = AP
INSERT INTO general_ledgers (store_id, coa_id, document_type, document_no, document_id, transaction_date, debit, credit, description) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='1301'), 'PURCHASE_INVOICE', 'PI-2024-0001', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), '2024-11-05', 12500000.00, 0.00, 'Persediaan barang dagang'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='2102'), 'PURCHASE_INVOICE', 'PI-2024-0001', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), '2024-11-05',  1375000.00, 0.00, 'PPN Masukan'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='2101'), 'PURCHASE_INVOICE', 'PI-2024-0001', (SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), '2024-11-05', 0.00, 13875000.00, 'Hutang usaha Indofood');

-- Pembayaran PI-2024-0001: AP turun, Kas turun
INSERT INTO general_ledgers (store_id, coa_id, document_type, document_no, document_id, transaction_date, debit, credit, description) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='2101'), 'VENDOR_PAYMENT', 'VPAY-2024-0001', NULL, '2024-12-01', 13875000.00, 0.00, 'Pelunasan hutang Indofood'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='1102'), 'VENDOR_PAYMENT', 'VPAY-2024-0001', NULL, '2024-12-01', 0.00, 13875000.00, 'Kas keluar untuk pelunasan');

-- SO-2024-0001 (tunai): Kas + Penjualan + Kembalian
INSERT INTO general_ledgers (store_id, coa_id, document_type, document_no, document_id, transaction_date, debit, credit, description) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='1101'), 'SALES_ORDER', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15', 950000.00, 0.00, 'Kas diterima'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='4101'), 'SALES_ORDER', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15', 0.00, 875000.00, 'Pendapatan penjualan'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='1101'), 'SALES_ORDER', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15', 0.00, 15000.00, 'Kembalian tunai'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='2102'), 'SALES_ORDER', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15', 0.00, 85000.00, 'PPN Keluaran');

-- HPP SO-2024-0001 (sum total_cost detail = 560.000+120.000+84.000+168.000 = 932.000)
INSERT INTO general_ledgers (store_id, coa_id, document_type, document_no, document_id, transaction_date, debit, credit, description) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='5101'), 'SALES_ORDER', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15', 932000.00, 0.00, 'HPP penjualan'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='1301'), 'SALES_ORDER', 'SO-2024-0001', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0001'), '2024-11-15', 0.00, 932000.00, 'Pengurangan persediaan (HPP)');

-- SO-2024-0003 (kredit): AR + Penjualan
INSERT INTO general_ledgers (store_id, coa_id, document_type, document_no, document_id, transaction_date, debit, credit, description) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='1201'), 'SALES_ORDER', 'SO-2024-0003', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0003'), '2024-11-15', 13200000.00, 0.00, 'Piutang Koperasi PT ABC'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='4101'), 'SALES_ORDER', 'SO-2024-0003', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0003'), '2024-11-15', 0.00, 12500000.00, 'Pendapatan penjualan kredit'),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM chart_of_accounts WHERE account_code='2102'), 'SALES_ORDER', 'SO-2024-0003', (SELECT id FROM sales_orders WHERE order_no='SO-2024-0003'), '2024-11-15', 0.00, 1200000.00, 'PPN Keluaran');