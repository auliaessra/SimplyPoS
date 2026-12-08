-- ============================================================
-- STEP 1: Insert opening balance ke item_ledgers
-- Idempoten: hanya insert jika belum ada entri OPENING
-- untuk kombinasi (item_id, store_id) tersebut
-- ============================================================
INSERT INTO item_ledgers (
    store_id, item_id, document_type, document_no, document_id,
    transaction_date, qty_ml, unit_cost, total_cost,
    balance_qty_ml, description, created_at
)
SELECT
    isp.store_id,
    isp.item_id,
    'OPENING',
    'OPENING-2024-11-01',
    NULL,
    DATE '2024-11-01',
    isp.stock_qty_ml,
    isp.buy_price,
    isp.stock_qty_ml * isp.buy_price,
    isp.stock_qty_ml,
    'Saldo awal persediaan per 1 November 2024',
    CURRENT_TIMESTAMP
FROM item_store_prices isp
WHERE NOT EXISTS (
    SELECT 1 FROM item_ledgers il
    WHERE il.item_id = isp.item_id
      AND il.store_id = isp.store_id
      AND il.document_type = 'OPENING'
);

-- ============================================================
-- STEP 2: Baru jalankan rekonsiliasi
-- ============================================================
UPDATE item_store_prices isp
SET stock_qty_ml = COALESCE((
    SELECT SUM(il.qty_ml)
    FROM item_ledgers il
    WHERE il.item_id = isp.item_id
      AND il.store_id = isp.store_id
), 0),
updated_at = CURRENT_TIMESTAMP;