-- Set NOT NULL constraint
ALTER TABLE item_store_prices
ALTER COLUMN stock_qty_ml
SET NOT NULL,
ALTER COLUMN min_stock_ml
SET NOT NULL,
ALTER COLUMN buy_price
SET NOT NULL,
ALTER COLUMN sell_price
SET NOT NULL;

-- Set default value
ALTER TABLE item_store_prices
ALTER COLUMN stock_qty_ml
SET DEFAULT 0,
ALTER COLUMN min_stock_ml
SET DEFAULT 0,
ALTER COLUMN buy_price
SET DEFAULT 0,
ALTER COLUMN sell_price
SET DEFAULT 0;