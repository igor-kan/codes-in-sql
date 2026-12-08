CREATE TEMP TABLE _pascal_row_binomial_d66_prop(flag INTEGER);
CREATE TEMP TRIGGER _pascal_row_binomial_d66_prop_trg BEFORE INSERT ON _pascal_row_binomial_d66_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_pascal WHERE coeff <= 0) = 0 AND (SELECT SUM(coeff) FROM v_d66_pascal) = 64 AND (SELECT COUNT(*) FROM v_d66_pascal) = 7) THEN RAISE(ABORT, 'property assertion failed for pascal_row_binomial_d66') END; END;
INSERT INTO _pascal_row_binomial_d66_prop VALUES (1);
