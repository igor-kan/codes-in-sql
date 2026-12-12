CREATE TEMP TABLE _month_over_month_growth_d70_prop(flag INTEGER);
CREATE TEMP TRIGGER _month_over_month_growth_d70_prop_trg BEFORE INSERT ON _month_over_month_growth_d70_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d70_mom) = 4 AND (SELECT COUNT(*) FROM v_d70_mom WHERE month = 1 AND prev_rev IS NULL) = 1 AND (SELECT COUNT(*) FROM v_d70_mom WHERE growth > 0) = 2 AND (SELECT COUNT(*) FROM v_d70_mom WHERE growth < 0) = 1) THEN RAISE(ABORT, 'property assertion failed for month_over_month_growth_d70') END; END;
INSERT INTO _month_over_month_growth_d70_prop VALUES (1);
