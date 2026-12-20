ALTER TABLE calendar_shares ADD COLUMN free_busy BOOLEAN NOT NULL DEFAULT 1;
UPDATE calendar_shares SET free_busy = 0 WHERE mode = 'full';
ALTER TABLE calendar_shares DROP COLUMN mode;
ALTER TABLE calendar_shares DROP COLUMN refresh_minutes;
