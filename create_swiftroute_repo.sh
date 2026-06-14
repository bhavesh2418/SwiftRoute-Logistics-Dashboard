#!/bin/bash

# ─────────────────────────────────────────────
#  SwiftRoute Logistics Dashboard — GitHub Repo Setup
#  Run: bash create_swiftroute_repo.sh
#  Requires: git, gh (GitHub CLI) — install gh from https://cli.github.com
# ─────────────────────────────────────────────

set -e

# ── CONFIG — edit these if needed ────────────
REPO_NAME="SwiftRoute-Logistics-Dashboard"
DESCRIPTION="End-to-end Power BI dashboard for logistics analytics — orders, drivers, vehicles & hub operations"
VISIBILITY="public"          # public | private
# ─────────────────────────────────────────────

echo ""
echo "🚚  SwiftRoute Logistics Dashboard — Repo Setup"
echo "────────────────────────────────────────────────"

# 1. Check dependencies
echo "▸ Checking dependencies..."
command -v git >/dev/null 2>&1 || { echo "❌  git not found. Install from https://git-scm.com"; exit 1; }
command -v gh  >/dev/null 2>&1 || { echo "❌  GitHub CLI (gh) not found. Install from https://cli.github.com"; exit 1; }

# 2. Authenticate check
echo "▸ Checking GitHub auth..."
gh auth status >/dev/null 2>&1 || { echo "❌  Not logged in. Run: gh auth login"; exit 1; }

# 3. Create local project folder
echo "▸ Creating local folder: $REPO_NAME"
mkdir -p "$REPO_NAME"
cd "$REPO_NAME"

# 4. Init git
git init
git checkout -b main

# 5. Create folder structure
echo "▸ Scaffolding folder structure..."
mkdir -p screenshots
mkdir -p data
mkdir -p docs

# 6. Create placeholder files so folders are tracked by git
touch screenshots/.gitkeep
touch data/.gitkeep
touch docs/.gitkeep

# 7. Write .gitignore
cat > .gitignore << 'EOF'
# Power BI temp files
*.pbix.lock
~$*.pbix

# OS files
.DS_Store
Thumbs.db

# Windows shortcuts
desktop.ini
EOF

# 8. Write README.md
cat > README.md << 'EOF'
# 🚚 SwiftRoute Logistics Dashboard

An end-to-end **Power BI dashboard** simulating real-world logistics and supply chain analytics — covering orders, drivers, vehicles, and hub operations.

## 📊 Dashboard Pages

| Page | Focus |
|------|-------|
| 1. Executive Overview | Total Orders, On-Time Delivery %, CSAT, Avg Delivery Time + MoM comparisons |
| 2. Drivers Overview | Experience vs. Rating, delay leaderboard, drill-through profile card |
| 3. Hubs Overview | Capacity vs. orders (6 hubs), performance ranking, day-wise heatmap |
| 4. Vehicles Overview | Fleet utilisation (45 vehicles), age vs. breakdown, orders by vehicle type |

## 📸 Screenshots

| Executive Overview | Drivers |
|---|---|
| ![Overview](screenshots/1_overview.png) | ![Drivers](screenshots/2_drivers.png) |

| Hubs | Vehicles |
|---|---|
| ![Hubs](screenshots/3_hubs.png) | ![Vehicles](screenshots/4_vehicles.png) |

## 🧮 Key DAX Measures

- **On-Time Delivery %** — delivered on/before promised date ÷ total orders
- **MoM / PM Variance** — month-over-month and prior-month comparisons for all KPIs
- **Hub Performance Ranking** — RANKX across hubs by orders processed & on-time rate
- **Dynamic KPI Selector** — SWITCH measure enabling drill-through KPI toggle
- **Driver Delay Score** — late deliveries per driver, ranked for leaderboard

## 🗂️ Data Model

Star schema with two fact tables and four dimension tables:

```
Orders (fact) ─┬─ Drivers    (dim)
               ├─ Vehicles   (dim)
               ├─ Hubs       (dim)
               └─ Calendar   (dim)

Breakdowns (fact) ── Vehicles (dim)
```

## 📁 Repository Structure

```
SwiftRoute-Logistics-Dashboard/
├── SwiftRoute_Dashboard.pbix   ← Power BI file
├── /screenshots                ← Dashboard preview images
│   ├── 1_overview.png
│   ├── 2_drivers.png
│   ├── 3_hubs.png
│   └── 4_vehicles.png
├── /data                       ← Sample CSV datasets
│   ├── Orders.csv
│   ├── Drivers.csv
│   ├── Vehicles.csv
│   ├── Hubs.csv
│   └── Calendar.csv
└── /docs
    └── Logistics_Dashboard.pdf ← Full project documentation
```

## 🛠️ Tools Used

![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=flat&logo=microsoft&logoColor=white)
![Power Query](https://img.shields.io/badge/Power%20Query-217346?style=flat&logo=microsoft&logoColor=white)

- **Power BI Desktop** — report building & visualisation
- **DAX** — KPI measures, time intelligence, dynamic selectors
- **Power Query (M)** — data transformation & model preparation

## 🚀 How to Use

1. Clone this repo
2. Open `SwiftRoute_Dashboard.pbix` in Power BI Desktop
3. If prompted, point the data source to the `/data` folder
4. Use the Year/Month slicers to explore different periods
5. Right-click any driver row → **Drill through** → Driver Profile

---

*Built to simulate real-world supply chain reporting, enabling stakeholders to identify underperforming hubs, high-delay drivers, and vehicles needing maintenance.*
EOF

# 9. Initial commit
echo "▸ Creating initial commit..."
git add .
git commit -m "feat: initial repo scaffold — folder structure, README, .gitignore"

# 10. Create GitHub repo and push
echo "▸ Creating GitHub repo: $REPO_NAME ($VISIBILITY)..."
gh repo create "$REPO_NAME" \
  --description "$DESCRIPTION" \
  --"$VISIBILITY" \
  --source=. \
  --remote=origin \
  --push

# 11. Done — print repo URL
echo ""
echo "✅  Repo created and pushed!"
echo ""
GITHUB_USER=$(gh api user --jq .login)
echo "🔗  URL: https://github.com/$GITHUB_USER/$REPO_NAME"
echo ""
echo "📂  Next — upload these files manually or via 'git add . && git commit && git push':"
echo "     • SwiftRoute_Dashboard.pbix   →  root"
echo "     • 1_overview.png … 4_vehicles.png  →  screenshots/"
echo "     • Orders.csv, Drivers.csv … →  data/"
echo "     • Logistics_Dashboard.pdf   →  docs/"
echo ""