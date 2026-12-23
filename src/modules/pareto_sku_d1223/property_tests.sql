CREATE TEMP TABLE _pareto_sku_d1223_prop(flag INTEGER);
CREATE TEMP TRIGGER _pareto_sku_d1223_prop_trg BEFORE INSERT ON _pareto_sku_d1223_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d1223_abc) = 4) THEN RAISE(ABORT, 'property assertion failed for pareto_sku_d1223') END; END;
INSERT INTO _pareto_sku_d1223_prop VALUES (1);
