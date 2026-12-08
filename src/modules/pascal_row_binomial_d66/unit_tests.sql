INSERT INTO d66_pascal_config VALUES (6);
CREATE TEMP TABLE _pascal_row_binomial_d66_chk(flag INTEGER);
CREATE TEMP TRIGGER _pascal_row_binomial_d66_chk_trg BEFORE INSERT ON _pascal_row_binomial_d66_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_pascal) = 7 AND (SELECT coeff FROM v_d66_pascal WHERE k = 3) = 20 AND (SELECT SUM(coeff) FROM v_d66_pascal) = 64 AND (SELECT MIN(coeff) FROM v_d66_pascal) = 1) THEN RAISE(ABORT, 'unit assertion failed for pascal_row_binomial_d66') END; END;
INSERT INTO _pascal_row_binomial_d66_chk VALUES (1);
