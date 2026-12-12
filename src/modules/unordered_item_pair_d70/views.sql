CREATE VIEW v_d70_pairs AS SELECT a.id AS id_a, b.id AS id_b, a.name || '-' || b.name AS pair
FROM d70_pair_items a JOIN d70_pair_items b ON a.id < b.id;
INSERT OR IGNORE INTO unordered_item_pair_d70_meta VALUES ('module', 'unordered_item_pair_d70');
