# F1 2026 Championship Forecast

> Who wins the 2026 title? Two different methods, and what it means when they disagree.

![SQL](https://img.shields.io/badge/SQL-BigQuery-4285F4?style=flat-square&logo=googlebigquery&logoColor=white)
![Python](https://img.shields.io/badge/Python-Monte%20Carlo-3776AB?style=flat-square&logo=python&logoColor=white)
![Tableau](https://img.shields.io/badge/Tableau-Dashboard-E97627?style=flat-square&logo=tableau&logoColor=white)

**Independent project. No affiliation with Formula 1 or any team.** Snapshot: Barcelona GP update.

![Dashboard](F1_2026_Dashboard.png)

## The idea

I forecast the 2026 drivers' championship two ways and compared them:

1. **A weighted SQL model in BigQuery.** It scores each driver as 55% current 2026 points + 25% recent momentum + 20% long-term points per race.
2. **A Monte Carlo simulation in Python.** It plays out the remaining 14 races 5,000 times, with random race-to-race variation and a 18% chance of a DNF per driver per race.

## Results

| Driver | SQL model score share | Monte Carlo title odds |
|---|---|---|
| Kimi Antonelli | 22.43% | **76.10%** |
| Lewis Hamilton | 17.97% | 15.32% |
| George Russell | 16.00% | 6.98% |
| Charles Leclerc | 11.87% | 0.86% |
| Lando Norris | 11.49% | 0.46% |
| Oscar Piastri | 10.14% | 0.26% |
| Max Verstappen | 10.11% | 0.02% |

## Why the two models disagree

Both put Antonelli first, but the SQL model gives him 22% and the simulation gives him 76%. They answer different questions. The SQL number is each driver's **share of a weighted score**. It spreads credit across everyone and cannot say how likely a title is. The simulation asks how often a driver ends the season on top, and a big points lead plus 14 races of noise compounds quickly. The disagreement is the finding: a score is not a probability.

## Honest limits

- The SQL "probability" column is a normalised score share, not a true probability.
- In the simulation, each driver's average points per race are **approximate values I entered by hand**, informed by the BigQuery recent-form view. They are not pulled directly from the model.
- Each driver is simulated independently with the same spread (standard deviation 10 points). Real seasons have correlated outcomes, such as a fast car helping both team-mates, which this ignores.
- Only seven drivers are modelled, and the 18% DNF rate is a fixed assumption.
- This is a point-in-time forecast from the Barcelona GP standings.

## Files

| File | What it is |
|---|---|
| `weighted_model.sql` | BigQuery weighted championship score |
| `performance_views.sql` | Views for long-term performance and recent momentum |
| `monte_carlo_simulation.py` | 5,000-run season simulation |
| `sql_model_output.csv` | SQL model output |
| `monte_carlo_output.csv` | Simulation output |
| `F1_2026_Dashboard.png` | Tableau dashboard export |

## How to run the simulation

```bash
pip install numpy pandas
python monte_carlo_simulation.py
```

The script prints each driver's championship probability and writes `monte_carlo_output.csv`.

## Contact

[LinkedIn](https://www.linkedin.com/in/vareshnirbhavne) | [Portfolio](https://vareshportfolio.vercel.app) | vareshworks@gmail.com
