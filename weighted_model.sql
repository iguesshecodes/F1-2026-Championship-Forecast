-- Platform: Google BigQuery
-- Dataset: f1_dataset
/*
=========================================
F1 2026 Championship Forecast Model
Weighted Championship Probability Model
Barcelona GP Update
=========================================
*/

WITH current_2026 AS (
  SELECT 'Kimi Antonelli' AS driver_name, 156 AS current_points UNION ALL
  SELECT 'Lewis Hamilton', 115 UNION ALL
  SELECT 'George Russell', 106 UNION ALL
  SELECT 'Charles Leclerc', 75 UNION ALL
  SELECT 'Lando Norris', 73 UNION ALL
  SELECT 'Oscar Piastri', 68 UNION ALL
  SELECT 'Max Verstappen', 55
),

model AS (
  SELECT
      c.driver_name,

      0.55 * c.current_points
      + 0.25 * COALESCE(r.recent_avg_points, 0)
      + 0.20 * COALESCE(l.avg_points_per_race, 0)
      AS championship_score

  FROM current_2026 c

  LEFT JOIN `advance-proton-493619-d8.f1_dataset.long_term_performance` l
      ON c.driver_name = l.driver_name

  LEFT JOIN `advance-proton-493619-d8.f1_dataset.recent_momentum` r
      ON c.driver_name = r.driver_name
)

SELECT
    ROW_NUMBER() OVER(ORDER BY championship_score DESC) AS predicted_rank_2026,
    driver_name,
    ROUND(championship_score,2) AS championship_score,
    ROUND(championship_score / SUM(championship_score) OVER() * 100, 2)
        AS championship_probability_percent
FROM model
ORDER BY predicted_rank_2026;