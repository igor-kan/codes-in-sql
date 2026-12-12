INSERT INTO d70_monthly VALUES (1, 100.0), (2, 120.0), (3, 90.0), (4, 135.0);
CREATE TEMP TABLE _month_over_month_growth_d70_chk(flag INTEGER);
CREATE TEMP TRIGGER _month_over_month_growth_d70_chk_trg BEFORE INSERT ON _month_over_month_growth_d70_chk
BEGIN SELECT CASE WHEN NOT ((SELECT prev_rev IS NULL FROM v_d70_mom WHERE month = 1) = 1 AND (SELECT ROUND(growth, 4) FROM v_d70_mom WHERE month = 2) = 0.2 AND (SELECT ROUND(growth, 4) FROM v_d70_mom WHERE month = 3) = -0.25 AND (SELECT ROUND(growth, 4) FROM v_d70_mom WHERE month = 4) = 0.5) THEN RAISE(ABORT, 'unit assertion failed for month_over_month_growth_d70') END; END;
INSERT INTO _month_over_month_growth_d70_chk VALUES (1);
