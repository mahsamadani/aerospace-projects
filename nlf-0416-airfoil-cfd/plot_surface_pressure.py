"""Plot the three archived CFD surface-pressure series."""

import csv
from pathlib import Path

import matplotlib.pyplot as plt


project_dir = Path(__file__).resolve().parent
series = {40284: ([], []), 80509: ([], []), 148364: ([], [])}
with (project_dir / "data" / "surface-pressure.csv").open(newline="") as stream:
    for row in csv.DictReader(stream):
        x, cp = series[int(row["mesh_elements"])]
        x.append(float(row["chordwise_coordinate_exported"]))
        cp.append(float(row["pressure_coefficient"]))

fig, ax = plt.subplots(figsize=(8, 4.5), layout="constrained")
markers = ("o", "s", "^")
colors = ("#0072B2", "#D55E00", "#009E73")
for (elements, (x, cp)), marker, color in zip(series.items(), markers, colors):
    ax.scatter(x, cp, s=22, marker=marker, facecolors="none", edgecolors=color,
               linewidths=0.85, label=f"{elements:,} elements")
ax.set(title="NLF(1)-0416 surface pressure",
       xlabel="Chordwise coordinate (as exported)", ylabel="Pressure coefficient, Cp")
ax.invert_yaxis()
ax.grid(alpha=0.22)
ax.legend()
fig.savefig(project_dir / "figures" / "surface-pressure.png", dpi=180)
