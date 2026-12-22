CREATE TEMP TABLE _sprint_predictability_d72_prop(flag INTEGER);
CREATE TEMP TRIGGER _sprint_predictability_d72_prop_trg BEFORE INSERT ON _sprint_predictability_d72_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d72_predictability) = 2 AND (SELECT SUM(sprints) FROM v_d72_predictability) = 5 AND (SELECT COUNT(*) FROM v_d72_predictability WHERE missed_sprints > sprints) = 0 AND (SELECT COUNT(*) FROM v_d72_predictability WHERE avg_completion_ratio <= 0) = 0) THEN RAISE(ABORT, 'property assertion failed for sprint_predictability_d72') END; END;
INSERT INTO _sprint_predictability_d72_prop VALUES (1);
