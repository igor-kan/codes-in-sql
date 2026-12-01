CREATE TEMP TABLE _simpson_diversity_index_d64_prop(flag INTEGER);
CREATE TEMP TRIGGER _simpson_diversity_index_d64_prop_trg BEFORE INSERT ON _simpson_diversity_index_d64_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d64_simpson WHERE simpson_x1000 < 0 OR simpson_x1000 > 1000 OR num > n * (n - 1)) = 0 AND (SELECT simpson_x1000 FROM v_d64_simpson WHERE site_id = 3) = 1000) THEN RAISE(ABORT, 'property assertion failed for simpson_diversity_index_d64') END; END;
INSERT INTO _simpson_diversity_index_d64_prop VALUES (1);
