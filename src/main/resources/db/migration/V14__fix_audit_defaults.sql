-- ============================================================
-- V14: Pastikan semua kolom audit punya DEFAULT
-- ============================================================

DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN
        SELECT table_name, column_name
        FROM information_schema.columns
        WHERE table_schema = 'public'
          AND column_name IN ('created_at', 'updated_at')
          AND is_nullable = 'NO'
          AND column_default IS NULL
    LOOP
        EXECUTE format(
            'ALTER TABLE %I ALTER COLUMN %I SET DEFAULT CURRENT_TIMESTAMP',
            r.table_name, r.column_name
        );
    END LOOP;
END $$;