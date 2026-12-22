INSERT INTO d72_sprint_results VALUES ('Alpha', 1, 20, 18), ('Alpha', 2, 20, 20), ('Alpha', 3, 30, 30), ('Beta', 1, 10, 5), ('Beta', 2, 10, 10);
CREATE TEMP TABLE _sprint_predictability_d72_chk(flag INTEGER);
CREATE TEMP TRIGGER _sprint_predictability_d72_chk_trg BEFORE INSERT ON _sprint_predictability_d72_chk
BEGIN SELECT CASE WHEN NOT ((SELECT avg_completion_ratio FROM v_d72_predictability WHERE team = 'Alpha') = 0.9667 AND (SELECT total_completed FROM v_d72_predictability WHERE team = 'Alpha') = 68 AND (SELECT missed_sprints FROM v_d72_predictability WHERE team = 'Alpha') = 1 AND (SELECT avg_completion_ratio FROM v_d72_predictability WHERE team = 'Beta') = 0.75 AND (SELECT missed_rate FROM v_d72_predictability WHERE team = 'Beta') = 0.5) THEN RAISE(ABORT, 'unit assertion failed for sprint_predictability_d72') END; END;
INSERT INTO _sprint_predictability_d72_chk VALUES (1);
