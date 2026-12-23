INSERT INTO d73_rentals VALUES (1, 'A1', 30, 10), (2, 'A1', 60, 0), (3, 'A2', 0, 20), (4, 'A2', 15, 5);
CREATE TEMP TABLE _rental_utilization_rate_d73_chk(flag INTEGER);
CREATE TEMP TRIGGER _rental_utilization_rate_d73_chk_trg BEFORE INSERT ON _rental_utilization_rate_d73_chk
BEGIN SELECT CASE WHEN NOT ((SELECT rentals FROM v_d73_rental_util WHERE asset_id = 'A1') = 2 AND (SELECT rented_hours FROM v_d73_rental_util WHERE asset_id = 'A1') = 90 AND (SELECT idle_hours FROM v_d73_rental_util WHERE asset_id = 'A1') = 10 AND (SELECT utilization_pct FROM v_d73_rental_util WHERE asset_id = 'A1') = 90.0 AND (SELECT utilization_pct FROM v_d73_rental_util WHERE asset_id = 'A2') = 37.5) THEN RAISE(ABORT, 'unit assertion failed for rental_utilization_rate_d73') END; END;
INSERT INTO _rental_utilization_rate_d73_chk VALUES (1);
