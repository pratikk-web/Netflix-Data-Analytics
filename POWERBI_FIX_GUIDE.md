# Power BI Fix Guide — Netflix Analytics Dashboard

This guide covers the **4 confirmed visual issues** found in `Netflix_Analytics.pbix`.  
Each fix is step-by-step with exact Power BI menu paths.

---

## Fix 1 — Rating Donut Chart Shows Wrong Subset (Page 1)

**Problem:** The "Total Titles by rating" donut on Page 1 shows only 5 ratings (~648 titles) instead of all 15 ratings (8,806 titles). A visual-level filter is accidentally applied.

**Steps to fix:**
1. Open `Netflix_Analytics.pbix` in Power BI Desktop
2. Navigate to **Page 1 (Netflix Overview)**
3. Click on the **"Total Titles by rating"** donut chart to select it
4. In the **Visualizations** pane on the right, click the **Filter icon** (funnel icon, third tab)
5. Look under **"Filters on this visual"**
6. You will see a filter on `rating` — click the **eraser icon** next to it to clear it
7. The donut should now show all 15 ratings with correct proportions:
   - TV-MA: 36.4%
   - TV-14: 24.5%
   - TV-PG: 9.8%
   - R: 9.1%
   - (and 11 more)

---

## Fix 2 — Genre Chart Uses Unsplit `listed_in` Values (Page 1)

**Problem:** The "Count of show_id by listed_in" bar chart shows raw genre combinations like "Anime Features" (a niche subset) instead of the actual top individual genres like "International Movies", "Dramas", "Comedies".

**Steps to fix in Power Query:**
1. In Power BI Desktop, click **Transform Data** → **Power Query Editor**
2. In the left panel, right-click your data source query → **Duplicate**
3. Name the duplicate `genres_expanded`
4. With `genres_expanded` selected:
   - Select the `listed_in` column
   - Go to **Transform** → **Split Column** → **By Delimiter**
   - Set delimiter to `, ` (comma + space)
   - Select **Rows** (not columns)
5. Rename the resulting column to `genre`
6. Keep only `show_id` and `genre` columns (delete the rest)
7. Click **Close & Apply**
8. Back in the report, create a **relationship** between `netflix_titles[show_id]` and `genres_expanded[show_id]`
9. Update the genre bar chart to use `genres_expanded[genre]` on the Y-axis

**Expected top genres after fix:**
| Genre | Count |
|---|---|
| International Movies | ~2,752 |
| Dramas | ~2,427 |
| Comedies | ~1,674 |
| Action & Adventure | ~1,404 |
| Documentaries | ~869 |

---

## Fix 3 — Total Titles KPI is Off by 1 (Page 1)

**Problem:** Dashboard shows `8805`, dataset has `8806` rows.

**Steps to fix:**
1. In Power BI Desktop, go to **Table View** (left sidebar, table icon)
2. Check if any row has a blank/null `show_id` — this row may be filtered by Power BI's default behavior
3. If found: in Power Query, add a step to fill blank `show_id` values:
   ```
   = Table.ReplaceValue(#"Previous Step", "", null, Replacer.ReplaceValue, {"show_id"})
   ```
4. Alternatively, update the **Total Titles** card DAX measure:
   ```dax
   Total Titles = COUNTROWS(netflix_titles)
   ```
   Make sure there is **no filter context** applied to this measure.
5. Apply the same fix to the **Total Movies** card (currently shows `6129`, should be `6130`).

---

## Fix 4 — Release Year X-Axis is Reversed (Page 1)

**Problem:** The "Total Titles by release_year" line chart X-axis runs right-to-left (2018 → 2012), making the trend look like a decline when it's actually growth.

**Steps to fix:**
1. Click on the **"Total Titles by release_year"** line chart
2. Click the **"..."** (More options) in the top-right corner of the visual
3. Select **Sort axis** → **release_year** → **Sort ascending**
4. The chart should now correctly show left-to-right growth from older to newer years

---

## Quick Verification Checklist

After all fixes, verify these numbers match:

| Visual | Expected Value |
|---|---|
| Total Titles KPI | 8,806 |
| Total Movies KPI | 6,130 |
| Total TV Shows KPI | 2,676 |
| Total Countries KPI | 123 |
| Top genre (bar chart) | International Movies |
| Rating donut largest slice | TV-MA (36.4%) |
| Release year axis direction | Left → Right (ascending) |

---

**Estimated time to complete all 4 fixes: ~30 minutes**

---

*Document Version: 1.0 | Project: Netflix Data Analytics | Author: Pratik Bhosale*
