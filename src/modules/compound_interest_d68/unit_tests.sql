INSERT INTO d68_interest_params VALUES (1, 1000.0, 0.05, 3), (2, 2000.0, 0.10, 2);
CREATE TEMP TABLE _compound_interest_d68_chk(flag INTEGER);
CREATE TEMP TRIGGER _compound_interest_d68_chk_trg BEFORE INSERT ON _compound_interest_d68_chk
BEGIN SELECT CASE WHEN NOT ((SELECT ROUND(balance, 4) FROM v_d68_compound WHERE id = 1 AND yr = 3) = 1157.625 AND (SELECT ROUND(balance, 4) FROM v_d68_compound WHERE id = 2 AND yr = 2) = 2420.0 AND (SELECT ROUND(balance, 4) FROM v_d68_compound WHERE id = 1 AND yr = 0) = 1000.0 AND (SELECT COUNT(*) FROM v_d68_compound WHERE id = 1) = 4) THEN RAISE(ABORT, 'unit assertion failed for compound_interest_d68') END; END;
INSERT INTO _compound_interest_d68_chk VALUES (1);
