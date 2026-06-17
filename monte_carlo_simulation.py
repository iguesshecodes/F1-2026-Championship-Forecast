"""
F1 2026 Championship Monte Carlo Simulation

This script simulates the remaining races of the 2026 Formula 1 season
using probabilistic modeling with performance variance and DNF risk.

Author: Your Name
"""
import random
import numpy as np
import pandas as pd

# ---------------------------
# CURRENT 2026 STANDINGS
# ---------------------------

drivers = {
    "Kimi Antonelli": 156,
    "Lewis Hamilton": 115,
    "George Russell": 106,
    "Charles Leclerc": 75,
    "Lando Norris": 73,
    "Oscar Piastri": 68,
    "Max Verstappen": 55
}

# ---------------------------
# AVERAGE POINTS PER RACE
# (from your BigQuery recent_avg_points)
# Put approximate realistic values here
# ---------------------------

avg_points = {
    "Kimi Antonelli": 16,
    "Lewis Hamilton": 15,
    "George Russell": 14,
    "Charles Leclerc": 13,
    "Lando Norris": 13,
    "Oscar Piastri": 12,
    "Max Verstappen": 12
}

# ---------------------------
# SIMULATION SETTINGS
# ---------------------------

remaining_races = 14
simulations = 5000
dnf_probability = 0.18

championship_wins = {driver: 0 for driver in drivers}

# ---------------------------
# MONTE CARLO LOOP
# ---------------------------

for _ in range(simulations):

    simulated_points = drivers.copy()

    for _ in range(remaining_races):
        for driver in simulated_points:

            # DNF chance
            if random.random() < dnf_probability:
                race_points = 0
            else:
                # Random variation around average
                race_points = np.random.normal(
                    avg_points[driver],
                    10 # standard deviation
                )
                race_points = max(0, race_points)

            simulated_points[driver] += race_points

    # Determine champion
    winner = max(simulated_points, key=simulated_points.get)
    championship_wins[winner] += 1

# ---------------------------
# CALCULATE PROBABILITIES
# ---------------------------

results = []

for driver, wins in championship_wins.items():
    probability = (wins / simulations) * 100
    results.append((driver, round(probability, 2)))

results.sort(key=lambda x: x[1], reverse=True)

print("\n2026 Championship Probability (Monte Carlo):\n")

for driver, probability in results:
    print(f"{driver}: {probability}%")
    df = pd.DataFrame(results, columns=["Driver", "Championship_Probability"])
    df.to_csv("monte_carlo_output.csv", index=False)