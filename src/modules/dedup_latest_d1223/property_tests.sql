CREATE TEMP TABLE _dedup_latest_d1223_prop(flag INTEGER);
CREATE TEMP TRIGGER _dedup_latest_d1223_prop_trg BEFORE INSERT ON _dedup_latest_d1223_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) = COUNT(DISTINCT entity) FROM v_d1223_latest) = 1) THEN RAISE(ABORT, 'property assertion failed for dedup_latest_d1223') END; END;
INSERT INTO _dedup_latest_d1223_prop VALUES (1);
