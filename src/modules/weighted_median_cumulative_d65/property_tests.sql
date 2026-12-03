CREATE TEMP TABLE _weighted_median_cumulative_d65_prop(flag INTEGER);
CREATE TEMP TRIGGER _weighted_median_cumulative_d65_prop_trg BEFORE INSERT ON _weighted_median_cumulative_d65_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_weighted_median m WHERE m.median_value < (SELECT MIN(i.value) FROM d65_wmed_items i WHERE i.group_id = m.group_id) OR m.median_value > (SELECT MAX(i.value) FROM d65_wmed_items i WHERE i.group_id = m.group_id)) = 0 AND (SELECT COUNT(*) FROM v_d65_weighted_median WHERE total_weight <= 0) = 0 AND (SELECT COUNT(*) FROM v_d65_weighted_median) = 3) THEN RAISE(ABORT, 'property assertion failed for weighted_median_cumulative_d65') END; END;
INSERT INTO _weighted_median_cumulative_d65_prop VALUES (1);
