-- COMPATIBLE VERSION: no WITH (CTE), no window functions, no subqueries inside views.
-- Works on SQL Server, MySQL (any version), MariaDB and SQLite.
-- Run ONE STATEMENT AT A TIME, in order (select the statement, then Execute).
-- Tables needed: DimCustomer, DimProduct, DimRep, DimTerritory, FactPotential, FactSales.
-- Business year = 2026.

-- STEP 1
CREATE VIEW v_sales_2026 AS
SELECT CustomerID,
       SUM(SalesUSDK) AS sales,
       SUM(CASE WHEN ProductID = 1 THEN SalesUSDK ELSE 0 END) AS lc_sales,
       SUM(CASE WHEN ProductID = 3 THEN SalesUSDK ELSE 0 END) AS ms_sales
FROM FactSales
WHERE QuarterStart >= '2026-01-01'
GROUP BY CustomerID;

-- STEP 2
CREATE VIEW v_potential AS
SELECT CustomerID,
       SUM(PotentialUSDK) AS potential,
       SUM(CASE WHEN ProductID = 1 THEN PotentialUSDK ELSE 0 END) AS lc_pot,
       SUM(CASE WHEN ProductID = 3 THEN PotentialUSDK ELSE 0 END) AS ms_pot
FROM FactPotential
GROUP BY CustomerID;

-- STEP 3
CREATE VIEW v_cust_2026 AS
SELECT c.CustomerID, c.CustomerName, c.Industry, c.Channel, c.HasSpecialist,
       t.Market, t.City, r.RepName, p.potential,
       COALESCE(s.sales, 0)                                AS sales,
       p.potential - COALESCE(s.sales, 0)                  AS white_space,
       ROUND(1.0 * COALESCE(s.sales, 0) / p.potential, 4)  AS penetration
FROM DimCustomer c
JOIN DimTerritory t   ON t.TerritoryID = c.TerritoryID
JOIN DimRep r         ON r.RepID = c.RepID
JOIN v_potential p    ON p.CustomerID = c.CustomerID
LEFT JOIN v_sales_2026 s ON s.CustomerID = c.CustomerID;

-- STEP 4
CREATE VIEW v_reps AS
SELECT t.City, COUNT(*) AS reps
FROM DimRep r
JOIN DimTerritory t ON t.TerritoryID = r.TerritoryID
GROUP BY t.City;

-- STEP 5
CREATE VIEW v_territory_base AS
SELECT City, Market, COUNT(*) AS accounts, SUM(potential) AS potential, SUM(sales) AS sales
FROM v_cust_2026
GROUP BY City, Market;

-- STEP 6
CREATE VIEW v_avg_ppr AS
SELECT 1.0 * SUM(b.potential) / SUM(r.reps) AS a
FROM v_territory_base b
JOIN v_reps r ON r.City = b.City;

-- STEP 7
CREATE VIEW v_territory_load AS
SELECT b.City, b.Market, r.reps, b.accounts,
       ROUND(1.0 * b.accounts / r.reps, 1)                         AS accounts_per_rep,
       ROUND(1.0 * b.potential / r.reps, 0)                        AS potential_per_rep,
       ROUND((1.0 * b.potential / r.reps) / v.a, 2)                AS load_index,
       ROUND(1.0 * b.sales / b.potential, 3)                       AS penetration,
       CASE WHEN (1.0 * b.potential / r.reps) / v.a > 1.3 THEN 'Overloaded'
            WHEN (1.0 * b.potential / r.reps) / v.a < 0.8 THEN 'Spare capacity'
            ELSE 'Balanced' END                                    AS status
FROM v_territory_base b
JOIN v_reps r ON r.City = b.City
CROSS JOIN v_avg_ppr v;

-- STEP 8
CREATE VIEW v_alerts AS
SELECT v.CustomerID, v.CustomerName, v.City, v.RepName, v.Channel, v.HasSpecialist,
       CASE WHEN v.potential > 1500 AND v.penetration < 0.3 THEN 'Underpenetrated key account'
            WHEN COALESCE(s.lc_sales, 0) > p.lc_pot * 0.5 AND COALESCE(s.ms_sales, 0) = 0 AND p.ms_pot > 300
                 THEN 'Cross-sell: LC base, no mass spec'
            WHEN v.Channel = 'Distributor' AND v.potential > 1800 THEN 'High-value account on distributor'
       END AS alert_type,
       CASE WHEN v.potential > 1500 AND v.penetration < 0.3 THEN v.white_space
            WHEN COALESCE(s.lc_sales, 0) > p.lc_pot * 0.5 AND COALESCE(s.ms_sales, 0) = 0 AND p.ms_pot > 300
                 THEN p.ms_pot
            WHEN v.Channel = 'Distributor' AND v.potential > 1800 THEN v.white_space
       END AS alert_value
FROM v_cust_2026 v
JOIN v_potential p ON p.CustomerID = v.CustomerID
LEFT JOIN v_sales_2026 s ON s.CustomerID = v.CustomerID;

-- ===== REPORTING QUERIES (run one at a time) =====

-- QUERY 1: headline KPIs (expect 607776 / 222104 / 385672 / 36.5)
SELECT SUM(potential) AS potential, SUM(sales) AS sales, SUM(white_space) AS white_space,
       ROUND(100.0 * SUM(sales) / SUM(potential), 1) AS penetration_pct
FROM v_cust_2026;

-- QUERY 2: territory load (expect Mumbai 1.75 and Seoul 1.42 Overloaded)
SELECT * FROM v_territory_load ORDER BY load_index DESC;

-- QUERY 3: alert summary (expect 41 / 26 / 6, total 73)
SELECT alert_type, COUNT(*) AS alerts, SUM(alert_value) AS value
FROM v_alerts
WHERE alert_type IS NOT NULL
GROUP BY alert_type
ORDER BY alerts DESC;

-- QUERY 4: specialist gap (expect No = 87 accounts, white space 212047)
SELECT HasSpecialist, COUNT(*) AS accounts, SUM(white_space) AS white_space,
       ROUND(100.0 * SUM(sales) / SUM(potential), 1) AS penetration_pct
FROM v_cust_2026
GROUP BY HasSpecialist;

-- QUERY 5: top 12 accounts by white space
--   SQL Server: change "SELECT" to "SELECT TOP 12" and delete the LIMIT line. MySQL / SQLite: keep as is.
SELECT CustomerName, City, Channel, white_space, ROUND(100 * penetration, 0) AS pen_pct
FROM v_cust_2026
ORDER BY white_space DESC
LIMIT 12;

-- QUERY 6: white space by market and product line (expect India / Mass spectrometry = 30831 first)
SELECT t.Market, pr.ProductLine,
       SUM(fp.PotentialUSDK) - COALESCE(SUM(fs.s), 0) AS white_space
FROM FactPotential fp
JOIN DimCustomer c  ON c.CustomerID = fp.CustomerID
JOIN DimTerritory t ON t.TerritoryID = c.TerritoryID
JOIN DimProduct pr  ON pr.ProductID = fp.ProductID
LEFT JOIN (SELECT CustomerID, ProductID, SUM(SalesUSDK) AS s FROM FactSales
           WHERE QuarterStart >= '2026-01-01' GROUP BY CustomerID, ProductID) fs
       ON fs.CustomerID = fp.CustomerID AND fs.ProductID = fp.ProductID
GROUP BY t.Market, pr.ProductLine
ORDER BY white_space DESC;
