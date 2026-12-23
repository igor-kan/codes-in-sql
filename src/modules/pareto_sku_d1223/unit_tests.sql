INSERT INTO d1223_sku VALUES ('S1',650),('S2',200),('S3',100),('S4',50);
CREATE TEMP TABLE _pareto_sku_d1223_chk(flag INTEGER);
CREATE TEMP TRIGGER _pareto_sku_d1223_chk_trg BEFORE INSERT ON _pareto_sku_d1223_chk
BEGIN SELECT CASE WHEN NOT ((SELECT tier FROM v_d1223_abc WHERE sku='S1') = 'A' AND (SELECT tier FROM v_d1223_abc WHERE sku='S4') = 'C') THEN RAISE(ABORT, 'unit assertion failed for pareto_sku_d1223') END; END;
INSERT INTO _pareto_sku_d1223_chk VALUES (1);
