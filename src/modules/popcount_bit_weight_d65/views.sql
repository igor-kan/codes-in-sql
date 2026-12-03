CREATE VIEW v_d65_popcount AS WITH RECURSIVE bits(id, cur, weight) AS (SELECT id, value, 0
FROM d65_pop_inputs
UNION ALL SELECT id, cur / 2, weight + (cur % 2)
FROM bits
WHERE cur > 0) SELECT id, MAX(weight) AS popcount
FROM bits
GROUP BY id;
INSERT OR IGNORE INTO popcount_bit_weight_d65_meta VALUES ('module', 'popcount_bit_weight_d65');
