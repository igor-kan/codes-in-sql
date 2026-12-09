CREATE TEMP TABLE _compound_interest_d68_prop(flag INTEGER);
CREATE TEMP TRIGGER _compound_interest_d68_prop_trg BEFORE INSERT ON _compound_interest_d68_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d68_compound) = 7 AND (SELECT COUNT(*) FROM v_d68_compound WHERE balance <= 0) = 0 AND (SELECT COUNT(*) FROM v_d68_compound WHERE id = 1 AND yr = 1) = 1 AND (SELECT ROUND(MAX(balance), 2) FROM v_d68_compound) = 2420.0) THEN RAISE(ABORT, 'property assertion failed for compound_interest_d68') END; END;
INSERT INTO _compound_interest_d68_prop VALUES (1);
