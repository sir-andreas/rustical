ALTER TABLE calendar_shares ADD COLUMN mode TEXT NOT NULL DEFAULT 'busy'
    CHECK (mode IN ('full', 'reduced', 'busy'));
UPDATE calendar_shares SET mode = 'full' WHERE free_busy = 0;
ALTER TABLE calendar_shares DROP COLUMN free_busy;
ALTER TABLE calendar_shares ADD COLUMN refresh_minutes INTEGER
    CHECK (refresh_minutes IS NULL OR (typeof(refresh_minutes) = 'integer' AND refresh_minutes BETWEEN 1 AND 4294967295));
