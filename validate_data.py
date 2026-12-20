"""
Netflix Data Analytics — Data Validation Script
================================================
Validates netflix_titles_cleaned_final.csv against expected quality rules.
Run from the project root:
    python validate_data.py

All checks print PASS or FAIL with details.
"""

import csv
import sys
import io
from pathlib import Path

# Force UTF-8 output on Windows
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8")

DATASET_PATH = Path("dataset/netflix_titles_cleaned_final.csv")

EXPECTED_COLUMNS = [
    "show_id", "type", "title", "director", "cast", "country",
    "date_added", "release_year", "rating", "duration", "listed_in",
    "description", "date_added_clean", "duration_value", "duration_unit",
    "year_added", "month_added", "month_name"
]

VALID_TYPES    = {"Movie", "TV Show"}
VALID_RATINGS  = {"TV-MA", "TV-14", "TV-PG", "R", "PG-13", "TV-Y7",
                  "TV-Y", "PG", "TV-G", "NR", "G", "TV-Y7-FV", "NC-17", "UR", "Unknown", ""}
VALID_DUR_UNITS = {"min", "Season", "Seasons"}

PASS = "\033[92mPASS\033[0m"
FAIL = "\033[91mFAIL\033[0m"

issues = []

def check(name, condition, detail=""):
    if condition:
        print(f"  {PASS}  {name}")
    else:
        print(f"  {FAIL}  {name}" + (f" — {detail}" if detail else ""))
        issues.append(name)

# ── Load dataset ──────────────────────────────────────────────────────────────
print(f"\nLoading: {DATASET_PATH}")
if not DATASET_PATH.exists():
    print(f"  ERROR: File not found at {DATASET_PATH}")
    sys.exit(1)

rows = []
with open(DATASET_PATH, encoding="utf-8") as f:
    reader = csv.DictReader(f)
    headers = reader.fieldnames
    for row in reader:
        rows.append(row)

total = len(rows)
print(f"  Loaded {total:,} rows, {len(headers)} columns\n")

# ── 1. Schema checks ──────────────────────────────────────────────────────────
print("── 1. Schema ─────────────────────────────────────────────────────────")
check("All 18 expected columns present",
      set(EXPECTED_COLUMNS) == set(headers),
      f"Missing: {set(EXPECTED_COLUMNS) - set(headers)}, Extra: {set(headers) - set(EXPECTED_COLUMNS)}")

# ── 2. Row count ──────────────────────────────────────────────────────────────
print("\n── 2. Row Count ──────────────────────────────────────────────────────")
check("Total rows ≥ 8000",           total >= 8000,          f"Got {total}")
check("Total rows in expected range", 8800 <= total <= 8850, f"Got {total} (expected ~8806)")

# ── 3. Primary key ────────────────────────────────────────────────────────────
print("\n── 3. Primary Key (show_id) ──────────────────────────────────────────")
show_ids = [r["show_id"].strip() for r in rows]
check("No duplicate show_id",   len(show_ids) == len(set(show_ids)),
      f"{len(show_ids) - len(set(show_ids))} duplicates found")
check("No blank show_id",       all(s != "" for s in show_ids),
      f"{sum(1 for s in show_ids if s == '')} blank show_ids")

# ── 4. Type column ────────────────────────────────────────────────────────────
print("\n── 4. Content Type ───────────────────────────────────────────────────")
types = [r["type"].strip() for r in rows]
invalid_types = [t for t in types if t not in VALID_TYPES]
check("All types are 'Movie' or 'TV Show'", len(invalid_types) == 0,
      f"{len(invalid_types)} invalid: {set(invalid_types)}")

movies  = sum(1 for t in types if t == "Movie")
tvshows = sum(1 for t in types if t == "TV Show")
check("Movies  + TV Shows = total rows", movies + tvshows == total,
      f"{movies} + {tvshows} = {movies+tvshows}, total = {total}")
print(f"       Movies: {movies:,} ({movies*100/total:.1f}%)  |  TV Shows: {tvshows:,} ({tvshows*100/total:.1f}%)")

# ── 5. Duration unit consistency ──────────────────────────────────────────────
print("\n── 5. Duration Unit Consistency ──────────────────────────────────────")
movie_bad_unit  = [r["title"] for r in rows if r["type"] == "Movie"   and r["duration_unit"].strip() not in ("min", "")]
tvshow_bad_unit = [r["title"] for r in rows if r["type"] == "TV Show" and r["duration_unit"].strip() not in ("Season", "Seasons", "")]
check("All Movies have duration_unit = 'min'",
      len(movie_bad_unit) == 0, f"{len(movie_bad_unit)} bad rows")
check("All TV Shows have duration_unit = 'Season'/'Seasons'",
      len(tvshow_bad_unit) == 0, f"{len(tvshow_bad_unit)} bad rows")

# ── 6. Ratings ────────────────────────────────────────────────────────────────
print("\n── 6. Ratings ────────────────────────────────────────────────────────")
ratings = [r["rating"].strip() for r in rows]
invalid_ratings = [rt for rt in ratings if rt not in VALID_RATINGS]
check("All ratings are known values", len(invalid_ratings) == 0,
      f"{len(invalid_ratings)} unknown: {set(invalid_ratings)}")
unknown_ratings = sum(1 for rt in ratings if rt in ("", "Unknown"))
check("Unknown/blank ratings < 1%",  unknown_ratings / total < 0.01,
      f"{unknown_ratings} ({unknown_ratings*100/total:.2f}%)")

# ── 7. Year added range ───────────────────────────────────────────────────────
print("\n── 7. Year Added ─────────────────────────────────────────────────────")
year_vals = []
for r in rows:
    y = r["year_added"].strip()
    if y:
        try:
            year_vals.append(int(float(y)))
        except ValueError:
            pass

check("year_added values in range 2008–2021",
      all(2008 <= y <= 2021 for y in year_vals),
      f"Out of range: {[y for y in year_vals if not (2008 <= y <= 2021)][:5]}")
missing_year = total - len(year_vals)
check("Missing year_added < 0.5%", missing_year / total < 0.005,
      f"{missing_year} missing ({missing_year*100/total:.2f}%)")

# ── 8. Missing values summary ─────────────────────────────────────────────────
print("\n── 8. Missing Values ─────────────────────────────────────────────────")
field_thresholds = {
    "director": 0.32, "cast": 0.10, "country": 0.10,
    "rating": 0.01,   "title": 0.001
}
for field, threshold in field_thresholds.items():
    missing = sum(1 for r in rows if r[field].strip() in ("", "Unknown"))
    pct = missing / total
    check(f"'{field}' missing rate < {threshold*100:.0f}%",
          pct < threshold, f"{missing} rows ({pct*100:.1f}%)")

# ── 9. date_added_clean format ────────────────────────────────────────────────
print("\n── 9. date_added_clean Format ────────────────────────────────────────")
import re
date_pattern = re.compile(r"^\d{4}-\d{2}-\d{2}$")
bad_dates = [r["date_added_clean"] for r in rows
             if r["date_added_clean"].strip() and not date_pattern.match(r["date_added_clean"].strip())]
check("date_added_clean follows YYYY-MM-DD format",
      len(bad_dates) == 0, f"{len(bad_dates)} bad dates: {bad_dates[:3]}")

# ── Summary ───────────────────────────────────────────────────────────────────
print("\n" + "═"*60)
if issues:
    print(f"\n⚠️  {len(issues)} check(s) failed:")
    for i in issues:
        print(f"   • {i}")
else:
    print("\n✅  All checks passed! Dataset is clean and consistent.")
print()
