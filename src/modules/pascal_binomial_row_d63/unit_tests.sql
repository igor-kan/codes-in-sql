INSERT INTO d63_pascal_config VALUES (4),(5);
CREATE TEMP TABLE _pascal_binomial_row_d63_chk(flag INTEGER);
CREATE TEMP TRIGGER _pascal_binomial_row_d63_chk_trg BEFORE INSERT ON _pascal_binomial_row_d63_chk
BEGIN SELECT CASE WHEN NOT ((SELECT coeff FROM v_d63_pascal WHERE n=4 AND k=2) = 6 AND (SELECT coeff FROM v_d63_pascal WHERE n=5 AND k=3) = 10 AND (SELECT SUM(coeff) FROM v_d63_pascal WHERE n=4) = 16 AND (SELECT COUNT(*) FROM v_d63_pascal WHERE n=5) = 6) THEN RAISE(ABORT, 'unit assertion failed for pascal_binomial_row_d63') END; END;
INSERT INTO _pascal_binomial_row_d63_chk VALUES (1);
