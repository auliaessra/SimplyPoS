-- ============================================================
-- 7. PURCHASE ORDERS
-- ============================================================
INSERT INTO purchase_orders (store_id, vendor_id, po_number, order_date, expected_date, status, notes, total_amount) VALUES
-- PG001
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-001' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'PO-2024-0001', '2024-11-01', '2024-11-05', 'RECEIVED', 'Restock mi instan & sarden', 12500000.00),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-002' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'PO-2024-0002', '2024-11-05', '2024-11-08', 'RECEIVED', 'Restock sabun & sampo', 15000000.00),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-003' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'PO-2024-0003', '2024-11-10', '2024-11-14', 'RECEIVED', 'Restock snack & biskuit', 9800000.00),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-004' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'PO-2024-0004', '2024-11-12', '2024-11-16', 'RECEIVED', 'Restock minuman', 6800000.00),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-005' AND store_id=(SELECT id FROM stores WHERE code='PG001')), 'PO-2024-0005', '2024-11-15', '2024-11-18', 'CONFIRMED', 'Restock rokok', 11000000.00),
-- PG002
((SELECT id FROM stores WHERE code='PG002'), (SELECT id FROM vendors WHERE code='VND-101' AND store_id=(SELECT id FROM stores WHERE code='PG002')), 'PO-2024-0101', '2024-11-03', '2024-11-07', 'RECEIVED', 'Restock Depok', 4500000.00),
-- PG003
((SELECT id FROM stores WHERE code='PG003'), (SELECT id FROM vendors WHERE code='VND-201' AND store_id=(SELECT id FROM stores WHERE code='PG003')), 'PO-2024-0201', '2024-11-08', '2024-11-12', 'RECEIVED', 'Restock awal Tangerang', 2800000.00)
ON CONFLICT (po_number) DO NOTHING;

-- Detail PO-2024-0001 (Indofood)
INSERT INTO purchase_order_items (purchase_order_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0001'), (SELECT id FROM items WHERE code='KLN-001'),  50.000, 112000.00, 5600000.00),
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0001'), (SELECT id FROM items WHERE code='KLN-002'),  30.000, 110000.00, 3300000.00),
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0001'), (SELECT id FROM items WHERE code='KLN-003'),  30.000, 108000.00, 3240000.00);

-- Detail PO-2024-0002 (Unilever)
INSERT INTO purchase_order_items (purchase_order_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0002'), (SELECT id FROM items WHERE code='KLN-020'),  30.000, 168000.00, 5040000.00),
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0002'), (SELECT id FROM items WHERE code='KLN-021'),  12.000, 276000.00, 3312000.00),
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0002'), (SELECT id FROM items WHERE code='KLN-023'),  12.000, 252000.00, 3024000.00);

-- Detail PO-2024-0003 (Mayora)
INSERT INTO purchase_order_items (purchase_order_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0003'), (SELECT id FROM items WHERE code='KLN-027'),  24.000, 192000.00, 4608000.00),
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0003'), (SELECT id FROM items WHERE code='KLN-028'),  24.000, 168000.00, 4032000.00);

-- Detail PO-2024-0004 (Wings)
INSERT INTO purchase_order_items (purchase_order_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0004'), (SELECT id FROM items WHERE code='KLN-006'),  24.000,  48000.00, 1152000.00),
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0004'), (SELECT id FROM items WHERE code='KLN-007'),  24.000,  60000.00, 1440000.00);

-- Detail PO-2024-0101 (Depok)
INSERT INTO purchase_order_items (purchase_order_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0101'), (SELECT id FROM items WHERE code='KLN-001'),  20.000, 114000.00, 2280000.00),
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0101'), (SELECT id FROM items WHERE code='KLN-006'),  20.000,  50000.00, 1000000.00);

-- Detail PO-2024-0201 (Tangerang)
INSERT INTO purchase_order_items (purchase_order_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0201'), (SELECT id FROM items WHERE code='KLN-001'),  10.000, 114000.00, 1140000.00),
((SELECT id FROM purchase_orders WHERE po_number='PO-2024-0201'), (SELECT id FROM items WHERE code='KLN-006'),  10.000,  50000.00,  500000.00);

-- ============================================================
-- 8. PURCHASE INVOICES
-- ============================================================
INSERT INTO purchase_invoices (store_id, vendor_id, purchase_order_id, invoice_no, vendor_invoice_no, invoice_date, due_date, status, notes, subtotal, tax_amount, total_amount, paid_amount) VALUES
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-001' AND store_id=(SELECT id FROM stores WHERE code='PG001')), (SELECT id FROM purchase_orders WHERE po_number='PO-2024-0001'), 'PI-2024-0001', 'IF/INV/2024/1101', '2024-11-05', '2024-12-05', 'PAID',         'Invoice Indofood',       12500000.00, 1375000.00, 13875000.00, 13875000.00),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-002' AND store_id=(SELECT id FROM stores WHERE code='PG001')), (SELECT id FROM purchase_orders WHERE po_number='PO-2024-0002'), 'PI-2024-0002', 'UL/2024/11/0022',  '2024-11-08', '2024-12-08', 'PARTIAL_PAID', 'Invoice Unilever',       15000000.00, 1650000.00, 16650000.00,  8000000.00),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-003' AND store_id=(SELECT id FROM stores WHERE code='PG001')), (SELECT id FROM purchase_orders WHERE po_number='PO-2024-0003'), 'PI-2024-0003', 'MY/2024/11/0033',  '2024-11-14', '2024-11-28', 'PAID',         'Invoice Mayora',          9800000.00, 1078000.00, 10878000.00, 10878000.00),
((SELECT id FROM stores WHERE code='PG001'), (SELECT id FROM vendors WHERE code='VND-004' AND store_id=(SELECT id FROM stores WHERE code='PG001')), (SELECT id FROM purchase_orders WHERE po_number='PO-2024-0004'), 'PI-2024-0004', 'WF/2024/11/0044',  '2024-11-16', '2024-12-07', 'POSTED',       'Invoice Wings',           6800000.00,  748000.00,  7548000.00,        0.00),
((SELECT id FROM stores WHERE code='PG002'), (SELECT id FROM vendors WHERE code='VND-101' AND store_id=(SELECT id FROM stores WHERE code='PG002')), (SELECT id FROM purchase_orders WHERE po_number='PO-2024-0101'), 'PI-2024-0101', 'IF/INV/2024/1102', '2024-11-07', '2024-12-07', 'PAID',         'Invoice Depok',           4500000.00,  495000.00,  4995000.00,  4995000.00),
((SELECT id FROM stores WHERE code='PG003'), (SELECT id FROM vendors WHERE code='VND-201' AND store_id=(SELECT id FROM stores WHERE code='PG003')), (SELECT id FROM purchase_orders WHERE po_number='PO-2024-0201'), 'PI-2024-0201', 'IF/INV/2024/1103', '2024-11-12', '2024-12-12', 'POSTED',       'Invoice Tangerang',       2800000.00,  308000.00,  3108000.00,        0.00)
ON CONFLICT (store_id, invoice_no) DO NOTHING;

-- Detail PI-2024-0001
INSERT INTO purchase_invoice_items (purchase_invoice_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), (SELECT id FROM items WHERE code='KLN-001'),  50.000, 112000.00, 5600000.00),
((SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), (SELECT id FROM items WHERE code='KLN-002'),  30.000, 110000.00, 3300000.00),
((SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0001'), (SELECT id FROM items WHERE code='KLN-003'),  30.000, 108000.00, 3240000.00);

-- Detail PI-2024-0002
INSERT INTO purchase_invoice_items (purchase_invoice_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0002'), (SELECT id FROM items WHERE code='KLN-020'),  30.000, 168000.00, 5040000.00),
((SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0002'), (SELECT id FROM items WHERE code='KLN-021'),  12.000, 276000.00, 3312000.00),
((SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0002'), (SELECT id FROM items WHERE code='KLN-023'),  12.000, 252000.00, 3024000.00);

-- Detail PI-2024-0004
INSERT INTO purchase_invoice_items (purchase_invoice_id, item_id, qty_ml, unit_cost, total_cost) VALUES
((SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0004'), (SELECT id FROM items WHERE code='KLN-006'),  24.000,  48000.00, 1152000.00),
((SELECT id FROM purchase_invoices WHERE invoice_no='PI-2024-0004'), (SELECT id FROM items WHERE code='KLN-007'),  24.000,  60000.00, 1440000.00);