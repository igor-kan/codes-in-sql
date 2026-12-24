CREATE VIEW v_d1224_pairs AS SELECT a.sku AS item_a, b.sku AS item_b, COUNT(*) AS co_cnt
FROM d1224_basket a JOIN d1224_basket b ON a.ord_id = b.ord_id AND a.sku < b.sku
GROUP BY a.sku, b.sku;
INSERT OR IGNORE INTO basket_pairs_d1224_meta VALUES ('module', 'basket_pairs_d1224');
