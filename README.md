# 🎬 Netflix Data Analytics

![Python](https://img.shields.io/badge/Python-3.8%2B-3776AB?logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?logo=powerbi&logoColor=black)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)

An end-to-end data analytics project analyzing Netflix's Movies and TV Shows catalog using **Python**, **Jupyter Notebook**, **MySQL**, and **Power BI**—from raw data ingestion and automated validation to SQL business analytics and interactive dashboarding.

---

## 📌 Project Overview

This project examines Netflix's content catalog (`8,806` unique titles spanning `1925–2021`) to uncover patterns across content formats, catalog growth, genre prevalence, audience ratings, geographic distribution, movie runtimes, TV show longevity, and acquisition lag.

### Key Objectives
- Clean, deduplicate, and standardize the raw Netflix titles dataset with reproducible Python logic.
- Validate data integrity automatically against 17 schema and quality rules ([validate_data.py](validate_data.py)).
- Perform Exploratory Data Analysis (EDA) and statistical analysis (correlation, acquisition lag, Shannon entropy diversity).
- Answer business questions in MySQL using window functions, `JSON_TABLE` multi-value splitting, and reusable views ([sql/netflix_analysis.sql](sql/netflix_analysis.sql)).
- Build a 3-page interactive Power BI dashboard for executive and content-level exploration.

---

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| **Python 3.8+** | Data cleaning, feature engineering, validation, and statistical analysis |
| **Jupyter Notebook** | Interactive EDA and visualization ([Netflix_Data_Analysis.ipynb](notebook/Netflix_Data_Analysis.ipynb)) |
| **Pandas & NumPy** | Data manipulation and numerical processing |
| **Matplotlib & Seaborn** | Exploratory and statistical charts |
| **SciPy** | Shannon entropy diversity metrics |
| **MySQL 8.0+** | Relational storage, indexing, `JSON_TABLE` splitting, window functions, and views |
| **Power BI Desktop** | 3-page interactive business intelligence dashboard |
| **Git & GitHub** | Version control and project hosting |

---

## 📂 Project Structure

```text
Netflix-Data-Analytics/
│
├── dataset/
│   ├── netflix_titles.csv                  # Raw Kaggle dataset (8,807 rows, 12 columns)
│   ├── cleaned_netflix_titles.csv          # Legacy notebook export (8,807 rows)
│   └── netflix_titles_cleaned_final.csv    # Canonical cleaned dataset (8,806 rows, 18 columns)
│
├── notebook/
│   └── Netflix_Data_Analysis.ipynb         # End-to-end cleaning, EDA & advanced analytics
│
├── sql/
│   └── netflix_analysis.sql                # Schema, indexes, LOAD DATA, 10 query sections, 5 views
│
├── powerbi/
│   └── Netflix_Analytics.pbix              # 3-page interactive Power BI dashboard
│
├── screenshots/
│   ├── Dashboard.png                       # Page 1 — Netflix Overview
│   ├── Geographic_Analysis.png             # Page 2 — Geographic Analysis
│   └── Content_Insights.png                # Page 3 — Content Insights
│
├── validate_data.py                        # 17-check automated dataset quality validator
├── requirements.txt                        # Pinned Python dependencies
├── ARCHITECTURE.md                         # System architecture and pipeline design
├── DATA_DICTIONARY.md                      # Schema, engineered columns, and data quality notes
├── INSTALL.md                              # Step-by-step local environment setup guide
├── POWERBI_FIX_GUIDE.md                    # Checklist of Power BI model/visual improvements
├── CHANGELOG.md                            # Semantic version history
├── .gitignore                              # Git ignore rules (excludes CSVs and .pbix binaries)
└── LICENSE                                 # MIT License
```

---

## 🔄 Workflow

```mermaid
flowchart LR
    A[Raw CSV<br/>8,807 rows] --> B[Python Cleaning<br/>& Deduplication]
    B --> C[Feature Engineering<br/>18 columns]
    C --> D[validate_data.py<br/>17 Quality Checks]
    D --> E[Canonical CSV<br/>8,806 rows]
    E --> F[MySQL 8.0<br/>Queries & Views]
    E --> G[Power BI<br/>3-Page Dashboard]
    F --> H[Business Insights]
    G --> H
```

---

## 📊 Dataset & Cleaning Pipeline

The raw dataset ([Kaggle Netflix Shows](https://www.kaggle.com/datasets/shivamb/netflix-shows)) contains 12 original fields (`show_id`, `type`, `title`, `director`, `cast`, `country`, `date_added`, `release_year`, `rating`, `duration`, `listed_in`, `description`).

### Cleaning & Feature Engineering ([Netflix_Data_Analysis.ipynb](notebook/Netflix_Data_Analysis.ipynb))
1. **CWD-independent path resolution & fail-fast loading:** Resolves project root automatically via `pathlib.Path` whether launched from the repo root or `notebook/`.
2. **Whitespace standardization & hidden deduplication:** Strips whitespace across text columns (removing trailing `\xa0` in `s6530` *"Consequences"*) and drops exact content duplicates ignoring `show_id` (`8,807 → 8,806` rows).
3. **Missing value & shifted-data repair:** Fills missing `director`, `cast`, `country`, `rating`, and `date_added` with `"Unknown"`; repairs 3 titles (`s5542`, `s5795`, `s5814`) whose duration values were shifted into `rating`.
4. **Engineered columns (6 added → 18 total):**
   - `date_added_clean` (`YYYY-MM-DD`)
   - `duration_value` (numeric `float64`) and `duration_unit` (`min`, `Season`, `Seasons`)
   - `year_added`, `month_added`, `month_name`
5. **Deterministic export:** Writes `dataset/netflix_titles_cleaned_final.csv` with LF (`\n`) line endings and verifies quality via `python validate_data.py`.

---

## 💡 Key Findings (Canonical 8,806-Title Catalog)

- **Catalog Mix:** **6,130 Movies (69.61%)** vs. **2,676 TV Shows (30.39%)**.
- **Catalog Growth:** Content additions span `2008–2021`, peaking in **2019 (`2,015` titles)**, followed by **2020 (`1,879`)** and **2018 (`1,649`)**; release years span `1925–2021` (peaking at `1,147` releases from 2018).
- **Top Producing Countries (127 unique, excluding `"Unknown"`):** **United States (`3,689`)**, **India (`1,046`)**, **United Kingdom (`804`)**, **Canada (`445`)**, and **France (`393`)**.
- **Top Genres (42 unique):** **International Movies (`2,751`)**, **Dramas (`2,426`)**, **Comedies (`1,674`)**, **International TV Shows (`1,351`)**, and **Documentaries (`869`)**.
- **Audience Ratings:** Skewed toward mature and teen audiences — **TV-MA (`3,206` / 36.4%)**, **TV-14 (`2,160` / 24.5%)**, **TV-PG (`863` / 9.8%)**, **R (`799` / 9.1%)**, and **PG-13 (`490` / 5.6%)**.
- **Duration & Seasons:** Movies average **99.56 minutes** (median `98 min`, range `3–312 min`); TV Shows average **1.76 seasons** (median `1`, range `1–17`), with **67.0% (`1,793` shows)** running for a single season.

---

## 🗄️ SQL Analysis ([sql/netflix_analysis.sql](sql/netflix_analysis.sql))

The MySQL 8.0 script creates `netflix_db.netflix_titles` with 5 indexes (`idx_type`, `idx_year_added`, `idx_release_year`, `idx_rating`, `idx_country`), loads `dataset/netflix_titles_cleaned_final.csv`, and implements 10 analytical sections plus 5 reusable views:

- `vw_overview` — Total titles, Movies vs. TV Shows counts and percentages
- `vw_content_growth` — Annual additions, cumulative catalog size, and YoY change (`LAG`, `SUM() OVER`)
- `vw_top_countries` — Multi-country entries exploded via `JSON_TABLE`
- `vw_top_genres` — Multi-genre `listed_in` entries exploded via `JSON_TABLE`
- `vw_rating_distribution` — Rating counts, share %, and Movie/TV split

---

## 📊 Power BI Dashboard

### Interactive Slicers
`Type` · `Release Year` · `Rating` · `Country` · `Duration`

### Dashboard Previews

**Page 1 — Netflix Overview** (KPI cards, Movies vs. TV Shows, top countries, world map, top genres, release-year trend, rating distribution)
![Netflix Overview Dashboard](screenshots/Dashboard.png)

**Page 2 — Geographic Analysis** (World map, top 10 countries, Movie vs. TV split by country, rating matrix)
![Geographic Analysis Dashboard](screenshots/Geographic_Analysis.png)

**Page 3 — Content Insights** (Rating distribution, TV show seasons, content by country, monthly additions, top genres)
![Content Insights Dashboard](screenshots/Content_Insights.png)

> See [POWERBI_FIX_GUIDE.md](POWERBI_FIX_GUIDE.md) for documented visual/model refinements in `Netflix_Analytics.pbix`.

---

## 🚀 Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/pratikk-web/Netflix-Data-Analytics.git
   cd Netflix-Data-Analytics
   ```

2. **Install Python dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Add the raw dataset** *(excluded from Git via `.gitignore`)*
   - Download `netflix_titles.csv` from [Kaggle](https://www.kaggle.com/datasets/shivamb/netflix-shows) and place it in `dataset/netflix_titles.csv`.

4. **Run the Jupyter Notebook & validate output**
   ```bash
   jupyter notebook notebook/Netflix_Data_Analysis.ipynb
   ```
   Run all cells sequentially to generate `dataset/netflix_titles_cleaned_final.csv`, then verify all 17 data quality checks:
   ```bash
   python validate_data.py
   ```

5. **Run SQL Analysis (MySQL 8.0+)**
   - Run [sql/netflix_analysis.sql](sql/netflix_analysis.sql) from the `sql/` directory (or update the `LOAD DATA LOCAL INFILE` path).

6. **Explore the Power BI Dashboard**
   - Open `powerbi/Netflix_Analytics.pbix` in Power BI Desktop.

For full setup and troubleshooting instructions, see [INSTALL.md](INSTALL.md).

---

## 📚 Documentation

- [ARCHITECTURE.md](ARCHITECTURE.md) — System architecture and pipeline stages
- [DATA_DICTIONARY.md](DATA_DICTIONARY.md) — Column definitions and cleaning notes
- [INSTALL.md](INSTALL.md) — Local environment setup guide
- [POWERBI_FIX_GUIDE.md](POWERBI_FIX_GUIDE.md) — Step-by-step Power BI visual fixes
- [CHANGELOG.md](CHANGELOG.md) — Version history

---

## 🚀 Future Improvements

- Extract cleaning logic into a standalone tested Python ETL module (`src/` + `pytest` + GitHub Actions CI).
- Add viewer ratings/engagement data for recommendation modeling and genre forecasting.
- Apply NLP topic/sentiment analysis on `description`.
- Build a web dashboard alternative (Streamlit / Dash).

---

## 👨‍💻 Author

**Pratik Bhosale** — B.Tech, Computer Science & Engineering  
`Python` · `SQL` · `MySQL` · `Power BI` · `Pandas` · `NumPy` · `Data Analytics`

## 📜 License

Licensed under the [MIT License](LICENSE).
