CREATE TEMP TABLE _ab_conversion_uplift_d71_prop(flag INTEGER);
CREATE TEMP TRIGGER _ab_conversion_uplift_d71_prop_trg BEFORE INSERT ON _ab_conversion_uplift_d71_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d71_uplift) = 2 AND (SELECT SUM(users) FROM v_d71_uplift) = 20 AND (SELECT COUNT(*) FROM v_d71_uplift WHERE rate < 0 OR rate > 1) = 0 AND (SELECT (SELECT rel_lift FROM v_d71_uplift WHERE variant = 'treatment') > (SELECT rel_lift FROM v_d71_uplift WHERE variant = 'control')) = 1) THEN RAISE(ABORT, 'property assertion failed for ab_conversion_uplift_d71') END; END;
INSERT INTO _ab_conversion_uplift_d71_prop VALUES (1);
