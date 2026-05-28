# 🏏 IPL Performance Dashboard — Power BI

An interactive Power BI dashboard that visualizes IPL (Indian Premier League) match data, covering team performance, player statistics, and season-wise trends. Built with Power Query for data transformation and DAX for dynamic measures.

---

## 📊 Dashboard Pages

| Page | Visuals Included |
|------|-----------------|
| **Overview** | Total matches, seasons, teams, title winners card |
| **Team Performance** | Win %, wins per season, head-to-head comparison, toss analysis |
| **Batting Stats** | Top run scorers, strike rate leaders, boundary hitters, season aggregates |
| **Bowling Stats** | Top wicket-takers, economy rate, bowling average, dot ball % |
| **Season Trends** | Year-wise runs, match counts, format evolution (franchise changes) |

---

## 🗂️ Project Structure

```
ipl-power-bi-dashboard/
├── data/
│   ├── matches.csv          # Match-level data (season, teams, winner, venue, toss)
│   └── deliveries.csv       # Ball-by-ball data (runs, wickets, extras)
├── power_query_transformations.m   # Data cleaning steps in Power Query (M language)
├── dax_measures.dax                # All DAX measures used in the report
├── dashboard_preview.png           # Screenshot of the dashboard (see below)
└── README.md
```

---

## 📦 Dataset

- **Source:** [IPL Dataset — Kaggle](https://www.kaggle.com/datasets/manasgarg/ipl)
- **matches.csv** — ~950 rows, 18 columns (2008–2022 seasons)
- **deliveries.csv** — ~179,000 rows, 21 columns (ball-by-ball)

---

## ⚙️ How to Open

1. Download [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (free)
2. Clone this repo
3. Place `matches.csv` and `deliveries.csv` in the `data/` folder
4. Open the `.pbix` file in Power BI Desktop
5. If prompted, refresh the data source path

> **No .pbix file?** Follow the setup guide below to build it from scratch using the provided queries and measures.

---

## 🔧 Setup from Scratch

### Step 1 — Load Data
- Open Power BI Desktop → Get Data → Text/CSV
- Load `data/matches.csv` and `data/deliveries.csv`

### Step 2 — Apply Power Query Transformations
- Open Power Query Editor
- Apply steps from `power_query_transformations.m`
- Key transformations:
  - Fixed data types (date, integers)
  - Removed null/no-result matches
  - Added `win_type`, `match_month` columns
  - Added `is_boundary`, `is_six` flags

### Step 3 — Create Relationships
In Model view:
```
matches[id]  <-- (1 to many) -->  deliveries[match_id]
```

### Step 4 — Add DAX Measures
- Create a `Measures` table
- Paste all measures from `dax_measures.dax`

### Step 5 — Build Visuals
Use these Power BI visual types:
- **Clustered Bar Chart** — Team wins comparison
- **Line Chart** — Season trends
- **Donut Chart** — Toss decision (bat/field)
- **Matrix Table** — Player stats leaderboard
- **Card** — KPI totals
- **Slicers** — Season, Team, Venue filters

---

## 🧠 Key Techniques Used

| Technique | Application |
|-----------|-------------|
| Power Query (M) | Data cleaning, type fixing, derived columns |
| DAX Measures | Win %, Strike Rate, Economy Rate, Bowling Avg |
| Window Functions (DAX) | `RANKX` for player leaderboards |
| Slicers & Filters | Season-wise and team-wise drill-down |
| Relationships | `matches` linked to `deliveries` on match_id |
| Calculated Columns | Boundary flags, win type classification |

---

## 📸 Dashboard Preview

*(Add a screenshot of your dashboard here)*

---

## 👨‍💻 About

Personal project exploring sports analytics with Power BI.  
Data sourced from Kaggle; cleaned and modeled for interactive analysis.

**Tools:** Power BI Desktop, Power Query, DAX  
**Dataset Period:** IPL 2008 – 2022
