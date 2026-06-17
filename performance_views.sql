-- Platform: Google BigQuery
-- Dataset: f1_dataset
/*
=========================================
F1 2026 Championship Forecast Model
Performance Views
Author: Your Name
=========================================
*/

-- ========================================
-- 1️⃣ Modern F1 Results (2015 onwards)
-- ========================================

CREATE OR REPLACE VIEW `advance-proton-493619-d8.f1_dataset.modern_f1_results` AS
SELECT
    r.year,
    r.round,
    r.name AS race_name,
    d.driverId,
    CONCAT(d.forename, ' ', d.surname) AS driver_name,
    c.name AS constructor_name,
    SAFE_CAST(res.position AS INT64) AS position,
    SAFE_CAST(res.grid AS INT64) AS grid,
    SAFE_CAST(res.points AS FLOAT64) AS points,
    SAFE_CAST(res.laps AS INT64) AS laps
FROM `advance-proton-493619-d8.f1_dataset.results` res
JOIN `advance-proton-493619-d8.f1_dataset.races` r
    ON res.raceId = r.raceId
JOIN `advance-proton-493619-d8.f1_dataset.drivers` d
    ON res.driverId = d.driverId
JOIN `advance-proton-493619-d8.f1_dataset.constructors` c
    ON res.constructorId = c.constructorId
WHERE r.year >= 2015;


-- ========================================
-- 2️⃣ Long-Term Performance View
-- ========================================

CREATE OR REPLACE VIEW `advance-proton-493619-d8.f1_dataset.long_term_performance` AS
SELECT
    driver_name,
    COUNT(*) AS total_races,
    AVG(points) AS avg_points_per_race,
    AVG(position) AS avg_finish_position,
    SUM(CASE WHEN position = 1 THEN 1 ELSE 0 END) / COUNT(*) AS win_rate,
    SUM(CASE WHEN position <= 3 THEN 1 ELSE 0 END) / COUNT(*) AS podium_rate
FROM `advance-proton-493619-d8.f1_dataset.modern_f1_results`
GROUP BY driver_name
HAVING COUNT(*) > 50;


-- ========================================
-- 3️⃣ Recent Momentum View (2023–2024)
-- ========================================

CREATE OR REPLACE VIEW `advance-proton-493619-d8.f1_dataset.recent_momentum` AS
SELECT
    driver_name,
    AVG(points) AS recent_avg_points,
    AVG(position) AS recent_avg_position,
    SUM(CASE WHEN position = 1 THEN 1 ELSE 0 END) / COUNT(*) AS recent_win_rate
FROM `advance-proton-493619-d8.f1_dataset.modern_f1_results`
WHERE year >= 2023
GROUP BY driver_name
HAVING COUNT(*) > 10;