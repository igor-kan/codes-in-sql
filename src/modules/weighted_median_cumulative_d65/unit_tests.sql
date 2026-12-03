INSERT INTO d65_wmed_items VALUES (1, 1, 10, 1), (1, 2, 20, 1), (1, 3, 30, 1), (2, 1, 10, 1), (2, 2, 50, 5), (3, 1, 5, 2), (3, 2, 7, 2);
CREATE TEMP TABLE _weighted_median_cumulative_d65_chk(flag INTEGER);
CREATE TEMP TRIGGER _weighted_median_cumulative_d65_chk_trg BEFORE INSERT ON _weighted_median_cumulative_d65_chk
BEGIN SELECT CASE WHEN NOT ((SELECT median_value FROM v_d65_weighted_median WHERE group_id = 1) = 20 AND (SELECT median_value FROM v_d65_weighted_median WHERE group_id = 2) = 50 AND (SELECT median_value FROM v_d65_weighted_median WHERE group_id = 3) = 5 AND (SELECT COUNT(*) FROM v_d65_weighted_median) = 3) THEN RAISE(ABORT, 'unit assertion failed for weighted_median_cumulative_d65') END; END;
INSERT INTO _weighted_median_cumulative_d65_chk VALUES (1);
