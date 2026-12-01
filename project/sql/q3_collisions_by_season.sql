-- Query 3: When collisions occur.
-- Show: hour, weekend status and total collisions.
-- Table: temporal
-- Uses: WHERE, SUM, GROUP BY, ORDER BY

SELECT year,
       weekend_flag,
       hour,
       SUM(collisions) AS collisions
FROM temporal
WHERE hour >= 1
GROUP BY year, weekend_flag, hour
ORDER BY weekend_flag, hour, year;
