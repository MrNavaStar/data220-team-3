-- Query 4: People killed or seriously injured by year and road-user mode.
-- Combine Serious and Major as the serious-injury tier.
-- Table: injuries
-- Uses: WHERE, SUM, GROUP BY, ORDER BY

SELECT year,
       injury_severity,
       injury_mode,
       SUM(sum_of_injuries_and_fatalities) AS people
FROM injuries
WHERE injury_severity IN ('Serious', 'Major', 'Fatal')
GROUP BY year, injury_severity, injury_mode
ORDER BY people DESC;
