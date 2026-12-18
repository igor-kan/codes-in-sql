CREATE VIEW v_d71_turnover AS WITH rolling AS (SELECT day, cogs, inventory, SUM(cogs) OVER (ORDER BY day ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS cogs3, AVG(inventory) OVER (ORDER BY day ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS inv_avg3
FROM d71_daily_stock) SELECT day, cogs3, ROUND(inv_avg3, 4) AS avg_inventory, ROUND(cogs3 / inv_avg3, 4) AS turnover3
FROM rolling;
INSERT OR IGNORE INTO rolling_turnover_window_d71_meta VALUES ('module', 'rolling_turnover_window_d71');
