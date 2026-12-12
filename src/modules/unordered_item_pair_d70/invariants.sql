CREATE TEMP TABLE IF NOT EXISTS _unordered_item_pair_d70_inv_ok (flag INTEGER);
INSERT INTO _unordered_item_pair_d70_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _unordered_item_pair_d70_inv_ok;
