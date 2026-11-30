CREATE TEMP TABLE _pascal_binomial_row_d63_prop(flag INTEGER);
CREATE TEMP TRIGGER _pascal_binomial_row_d63_prop_trg BEFORE INSERT ON _pascal_binomial_row_d63_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d63_pascal a JOIN v_d63_pascal b ON a.n = b.n AND a.k = b.n - b.k WHERE a.coeff != b.coeff) = 0 AND (SELECT COUNT(*) FROM v_d63_pascal) = (SELECT SUM(n + 1) FROM d63_pascal_config)) THEN RAISE(ABORT, 'property assertion failed for pascal_binomial_row_d63') END; END;
INSERT INTO _pascal_binomial_row_d63_prop VALUES (1);
