"""Draws docs/netflix_overview.png from the cleaned CSV files.   Run: python scripts/make_chart.py"""
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
n = pd.read_csv(ROOT / "data" / "netflix_originals.csv", parse_dates=["Premiere_Date"])
g = pd.read_csv(ROOT / "data" / "genre_details.csv")
m = n.merge(g, on="GenreID")
RED, GREY, DARK = "#B20710", "#8A8F98", "#221F1F"
plt.rcParams.update({"font.family": "DejaVu Sans", "axes.spines.top": False, "axes.spines.right": False, "font.size": 10})
fig, ax = plt.subplots(2, 2, figsize=(13, 9))
fig.suptitle("Netflix Originals: 584 titles, 19 genres", fontsize=15, fontweight="bold", color=DARK, x=0.06, ha="left")
overall = n.IMDBScore.mean()

s = m.groupby("Genre").IMDBScore.agg(["mean", "count"]).sort_values("mean")
a = ax[0, 0]
bars = a.barh(s.index, s["mean"], color=[RED if c >= 10 else GREY for c in s["count"]])
for b, (mean, cnt) in zip(bars, s.itertuples(index=False)):
    a.text(mean + 0.05, b.get_y() + b.get_height() / 2, f"{mean:.2f} (n={cnt})", va="center", fontsize=8, zorder=5,
           bbox=dict(facecolor="white", edgecolor="none", pad=0.6))
a.axvline(overall, color=DARK, ls="--", lw=1, zorder=0, label=f"all titles {overall:.2f}"); a.legend(frameon=False, loc="lower right", fontsize=8)
a.set_xlim(0, 9.3); a.set_title("Average IMDb score by genre (grey = fewer than 10 titles)", loc="left", fontweight="bold", color=DARK, fontsize=10)

c = m.groupby("Genre").size().sort_values()
a = ax[0, 1]
bars = a.barh(c.index, c.values, color=RED)
for b, v in zip(bars, c.values):
    a.text(v + 2, b.get_y() + b.get_height() / 2, str(v), va="center", fontsize=8)
a.set_xlim(0, 180); a.set_title("Number of titles by genre", loc="left", fontweight="bold", color=DARK, fontsize=10)

a = ax[1, 0]
a.hist(n.IMDBScore, bins=[x / 2 for x in range(4, 19)], color=RED, edgecolor="white")
a.axvline(overall, color=DARK, ls="--", lw=1); a.text(overall - 0.08, a.get_ylim()[1] * 0.95, f"average {overall:.2f}", fontsize=9, ha="right")
a.set_xlabel("IMDb score"); a.set_ylabel("Titles"); a.set_title("Distribution of IMDb scores", loc="left", fontweight="bold", color=DARK, fontsize=10)

y = n.Premiere_Date.dt.year.value_counts().sort_index()
a = ax[1, 1]
bars = a.bar(y.index.astype(str), y.values, color=[RED] * 7 + [GREY])
for b, v in zip(bars, y.values):
    a.text(b.get_x() + b.get_width() / 2, v + 2, str(v), ha="center", fontsize=9)
a.set_title("Titles by premiere year (2021 = data ends in October)", loc="left", fontweight="bold", color=DARK, fontsize=10)
fig.text(0.06, 0.005, "Data: Netflix_Originals and Genre_Details files from the project brief, after cleaning (see README).", fontsize=8, color=GREY)
plt.tight_layout(rect=(0, 0.02, 1, 0.95))
(ROOT / "docs").mkdir(exist_ok=True)
fig.savefig(ROOT / "docs" / "netflix_overview.png", dpi=130)
print("saved")
