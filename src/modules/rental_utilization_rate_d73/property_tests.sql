CREATE TEMP TABLE _rental_utilization_rate_d73_prop(flag INTEGER);
CREATE TEMP TRIGGER _rental_utilization_rate_d73_prop_trg BEFORE INSERT ON _rental_utilization_rate_d73_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d73_rental_util) = 2 AND (SELECT SUM(rentals) FROM v_d73_rental_util) = 4 AND (SELECT COUNT(*) FROM v_d73_rental_util WHERE utilization_pct < 0 OR utilization_pct > 100) = 0 AND (SELECT SUM(rented_hours) FROM v_d73_rental_util) = 105) THEN RAISE(ABORT, 'property assertion failed for rental_utilization_rate_d73') END; END;
INSERT INTO _rental_utilization_rate_d73_prop VALUES (1);
