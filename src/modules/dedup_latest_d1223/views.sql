CREATE VIEW v_d1223_latest AS WITH ranked AS (SELECT entity, ts, seq, val, ROW_NUMBER() OVER (PARTITION BY entity ORDER BY ts DESC, seq DESC) AS rn
FROM d1223_cdc) SELECT entity, ts, seq, val
FROM ranked
WHERE rn = 1;
INSERT OR IGNORE INTO dedup_latest_d1223_meta VALUES ('module', 'dedup_latest_d1223');
