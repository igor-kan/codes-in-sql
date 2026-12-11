CREATE VIEW v_d69_depr AS WITH RECURSIVE s(id, yr, book) AS (SELECT id, 0, cost
FROM d69_assets
UNION ALL SELECT s.id, s.yr + 1, s.book - (a.cost - a.salvage) / a.life
FROM s JOIN d69_assets a ON s.id = a.id
WHERE s.yr < a.life) SELECT id, yr, book
FROM s;
INSERT OR IGNORE INTO straight_line_depreciation_d69_meta VALUES ('module', 'straight_line_depreciation_d69');
