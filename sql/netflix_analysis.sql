
DROP DATABASE IF EXISTS netflix_db;
CREATE DATABASE netflix_db;
USE netflix_db;

CREATE TABLE netflix_titles (
    show_id          VARCHAR(20)   PRIMARY KEY,
    type             VARCHAR(20),
    title            TEXT,
    director         VARCHAR(500),
    cast             TEXT,
    country          VARCHAR(300),
    date_added       VARCHAR(50),
    release_year     INT,
    rating           VARCHAR(20),
    duration         VARCHAR(50),
    listed_in        TEXT,
    description      TEXT,
    date_added_clean DATE,
    duration_value   DECIMAL(6,1),
    duration_unit    VARCHAR(20),
    year_added       INT,
    month_added      INT,
    month_name       VARCHAR(20)
);

-- Indexes for frequently queried columns
CREATE INDEX idx_type         ON netflix_titles(type);
CREATE INDEX idx_year_added   ON netflix_titles(year_added);
CREATE INDEX idx_release_year ON netflix_titles(release_year);
CREATE INDEX idx_rating       ON netflix_titles(rating);
CREATE INDEX idx_country      ON netflix_titles(country(50));

-- NOTE: Run this script from the sql/ directory, or update the path below.
-- The path below uses the project root as the base directory.
LOAD DATA LOCAL INFILE '../dataset/netflix_titles_cleaned_final.csv'
INTO TABLE netflix_titles
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES  TERMINATED BY '\n'
IGNORE 1 ROWS;


-- =============================================================================
-- 1.  BASIC OVERVIEW METRICS  (matches dashboard KPI cards)
-- =============================================================================

-- 1.1  Total number of titles
SELECT COUNT(*) AS total_titles
FROM   netflix_titles;

-- 1.2  Total Movies
SELECT COUNT(*) AS total_movies
FROM   netflix_titles
WHERE  type = 'Movie';

-- 1.3  Total TV Shows
SELECT COUNT(*) AS total_tv_shows
FROM   netflix_titles
WHERE  type = 'TV Show';

-- 1.4  Total unique countries
SELECT COUNT(DISTINCT TRIM(country_name)) AS total_countries
FROM   netflix_titles
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(country, ', ', '","'), '"]'),
    '$[*]' COLUMNS (country_name VARCHAR(200) PATH '$')
) AS countries
WHERE  country != 'Unknown';

-- 1.5  Movies vs TV Shows – count and percentage
SELECT
    type,
    COUNT(*)                                                                    AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM netflix_titles), 2)         AS percentage
FROM   netflix_titles
GROUP  BY type
ORDER  BY count DESC;


-- =============================================================================
-- 2.  CONTENT GROWTH OVER TIME
-- =============================================================================

-- 2.1  Total titles added per year
SELECT   year_added,
         COUNT(*) AS titles_added
FROM     netflix_titles
WHERE    year_added IS NOT NULL
GROUP BY year_added
ORDER BY year_added;

-- 2.2  Year with the highest number of titles added
SELECT   year_added,
         COUNT(*) AS titles_added
FROM     netflix_titles
WHERE    year_added IS NOT NULL
GROUP BY year_added
ORDER BY titles_added DESC
LIMIT    1;

-- 2.3  Monthly content additions (across all years)
SELECT   month_name,
         month_added,
         COUNT(*) AS titles_added
FROM     netflix_titles
WHERE    month_added IS NOT NULL
GROUP BY month_name, month_added
ORDER BY month_added;

-- 2.4  Year-over-year growth
SELECT
    year_added,
    COUNT(*)                                                                     AS titles_added,
    COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY year_added)                          AS yoy_change,
    ROUND(
        (COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY year_added)) * 100.0
        / LAG(COUNT(*)) OVER (ORDER BY year_added), 2
    )                                                                            AS yoy_pct_change
FROM   netflix_titles
WHERE  year_added IS NOT NULL
GROUP  BY year_added
ORDER  BY year_added;

-- 2.5  Cumulative titles added over the years
SELECT
    year_added,
    COUNT(*)                                       AS titles_added,
    SUM(COUNT(*)) OVER (ORDER BY year_added)       AS cumulative_titles
FROM   netflix_titles
WHERE  year_added IS NOT NULL
GROUP  BY year_added
ORDER  BY year_added;


-- =============================================================================
-- 3.  COUNTRY ANALYSIS  (matches "Count of show_id by country" & map visual)
-- =============================================================================

-- 3.1  Top 10 countries by total content
SELECT   TRIM(country_name) AS country,
         COUNT(*) AS total_titles
FROM     netflix_titles
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(country, ', ', '","'), '"]'),
    '$[*]' COLUMNS (country_name VARCHAR(200) PATH '$')
) AS countries
WHERE    country != 'Unknown'
GROUP BY TRIM(country_name)
ORDER BY total_titles DESC
LIMIT    10;

-- 3.2  Top 10 countries – Movies only
SELECT   TRIM(country_name) AS country,
         COUNT(*) AS total_movies
FROM     netflix_titles
CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(country, ', ', '","'), '"]'),
        '$[*]' COLUMNS (country_name VARCHAR(200) PATH '$')
) AS countries
WHERE    type = 'Movie'
  AND    country != 'Unknown'
GROUP BY TRIM(country_name)
ORDER BY total_movies DESC
LIMIT    10;

-- 3.3  Top 10 countries – TV Shows only
SELECT   TRIM(country_name) AS country,
         COUNT(*) AS total_tv_shows
FROM     netflix_titles
CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(country, ', ', '","'), '"]'),
        '$[*]' COLUMNS (country_name VARCHAR(200) PATH '$')
) AS countries
WHERE    type = 'TV Show'
  AND    country != 'Unknown'
GROUP BY TRIM(country_name)
ORDER BY total_tv_shows DESC
LIMIT    10;

-- 3.4  Country-wise split between Movies and TV Shows (Top 20)
SELECT
    TRIM(country_name) AS country,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END) AS movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) AS tv_shows,
    COUNT(*)                                           AS total
FROM   netflix_titles
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(country, ', ', '","'), '"]'),
    '$[*]' COLUMNS (country_name VARCHAR(200) PATH '$')
) AS countries
WHERE  country != 'Unknown'
GROUP  BY TRIM(country_name)
ORDER  BY total DESC
LIMIT  20;


-- =============================================================================
-- 4.  GENRE / CATEGORY ANALYSIS  (matches "Count of show_id by listed_in")
-- =============================================================================

-- 4.1  Most common individual genres (JSON_TABLE splits comma-separated values)
SELECT   TRIM(genre)   AS genre,
         COUNT(*)      AS title_count
FROM     netflix_titles
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(listed_in, ', ', '","'), '"]'),
    '$[*]' COLUMNS (genre VARCHAR(200) PATH '$')
) AS genres
GROUP BY genre
ORDER BY title_count DESC
LIMIT    20;

-- 4.2  Simpler genre count (raw listed_in strings)
SELECT   listed_in,
         COUNT(*) AS count
FROM     netflix_titles
GROUP BY listed_in
ORDER BY count DESC
LIMIT    20;

-- 4.3  Genre breakdown by content type
SELECT
    TRIM(genre)                                              AS genre,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END)       AS movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END)       AS tv_shows
FROM     netflix_titles
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(listed_in, ', ', '","'), '"]'),
    '$[*]' COLUMNS (genre VARCHAR(200) PATH '$')
) AS genres
GROUP BY genre
ORDER BY (movies + tv_shows) DESC
LIMIT    20;


-- =============================================================================
-- 5.  RATING ANALYSIS  (matches "Total Titles by rating" donut chart)
-- =============================================================================

-- 5.1  Distribution of content ratings
SELECT   rating,
         COUNT(*) AS count
FROM     netflix_titles
GROUP BY rating
ORDER BY count DESC;

-- 5.2  Ratings by content type
SELECT
    rating,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END) AS movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) AS tv_shows,
    COUNT(*)                                           AS total
FROM   netflix_titles
GROUP  BY rating
ORDER  BY total DESC;

-- 5.3  Percentage of each rating
SELECT
    rating,
    COUNT(*)                                                                    AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM netflix_titles), 2)         AS percentage
FROM   netflix_titles
GROUP  BY rating
ORDER  BY count DESC;


-- =============================================================================
-- 6.  RELEASE YEAR ANALYSIS  (matches "Total Titles by release_year" line chart)
-- =============================================================================

-- 6.1  Titles by release year
SELECT   release_year,
         COUNT(*) AS total_titles
FROM     netflix_titles
WHERE    release_year IS NOT NULL
GROUP BY release_year
ORDER BY release_year;

-- 6.2  Top 5 release years
SELECT   release_year,
         COUNT(*) AS total_titles
FROM     netflix_titles
GROUP BY release_year
ORDER BY total_titles DESC
LIMIT    5;

-- 6.3  Average lag between release year and Netflix addition
SELECT
    type,
    ROUND(AVG(year_added - release_year), 2) AS avg_years_to_netflix
FROM   netflix_titles
WHERE  year_added IS NOT NULL
  AND  release_year IS NOT NULL
GROUP  BY type;

-- 6.4  Titles released before 2000 still on Netflix
SELECT COUNT(*) AS classic_titles
FROM   netflix_titles
WHERE  release_year < 2000;


-- =============================================================================
-- 7.  DURATION ANALYSIS
-- =============================================================================

-- 7.1  Average movie duration (minutes)
SELECT ROUND(AVG(duration_value), 2) AS avg_movie_duration_mins
FROM   netflix_titles
WHERE  type = 'Movie'
  AND  duration_unit = 'min';

-- 7.2  Movie duration distribution (bucketed)
SELECT
    CASE
        WHEN duration_value <  60  THEN 'Under 60 min'
        WHEN duration_value <  90  THEN '60-89 min'
        WHEN duration_value < 120  THEN '90-119 min'
        WHEN duration_value < 150  THEN '120-149 min'
        ELSE                            '150+ min'
    END          AS duration_bucket,
    COUNT(*)     AS movie_count
FROM   netflix_titles
WHERE  type = 'Movie'
  AND  duration_unit = 'min'
GROUP  BY duration_bucket
ORDER  BY MIN(duration_value);

-- 7.3  Shortest movies
SELECT title, duration_value AS duration_mins
FROM   netflix_titles
WHERE  type = 'Movie' AND duration_unit = 'min'
ORDER  BY duration_value ASC
LIMIT  5;

-- 7.4  Longest movies
SELECT title, duration_value AS duration_mins
FROM   netflix_titles
WHERE  type = 'Movie' AND duration_unit = 'min'
ORDER  BY duration_value DESC
LIMIT  5;

-- 7.5  TV Show season distribution
SELECT
    duration_value AS seasons,
    COUNT(*)       AS show_count
FROM   netflix_titles
WHERE  type = 'TV Show'
  AND  duration_unit IN ('Season', 'Seasons')
GROUP  BY seasons
ORDER  BY seasons;

-- 7.6  Average number of seasons per TV Show
SELECT ROUND(AVG(duration_value), 2) AS avg_seasons
FROM   netflix_titles
WHERE  type = 'TV Show'
  AND  duration_unit IN ('Season', 'Seasons');


-- =============================================================================
-- 8.  DIRECTOR & CAST INSIGHTS
-- =============================================================================

-- 8.1  Top 10 directors by number of titles
SELECT   director,
         COUNT(*) AS title_count
FROM     netflix_titles
WHERE    director != 'Unknown'
GROUP BY director
ORDER BY title_count DESC
LIMIT    10;

-- 8.2  Directors who directed both Movies and TV Shows
SELECT
    director,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END) AS movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) AS tv_shows
FROM   netflix_titles
WHERE  director != 'Unknown'
GROUP  BY director
HAVING movies > 0 AND tv_shows > 0
ORDER  BY (movies + tv_shows) DESC
LIMIT  10;


-- =============================================================================
-- 9.  REUSABLE VIEWS  (business-ready summaries for dashboards & reporting)
-- =============================================================================

-- 9.1  Overview KPIs
CREATE OR REPLACE VIEW vw_overview AS
SELECT
    COUNT(*)                                                              AS total_titles,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END)                    AS total_movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END)                    AS total_tv_shows,
    ROUND(SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS movie_pct,
    ROUND(SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS tv_show_pct
FROM netflix_titles;

-- 9.2  Content growth by year
CREATE OR REPLACE VIEW vw_content_growth AS
SELECT
    year_added,
    COUNT(*)                                       AS titles_added,
    SUM(COUNT(*)) OVER (ORDER BY year_added)       AS cumulative_titles,
    COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY year_added) AS yoy_change
FROM   netflix_titles
WHERE  year_added IS NOT NULL
GROUP  BY year_added
ORDER  BY year_added;

-- 9.3  Top countries (properly split)
CREATE OR REPLACE VIEW vw_top_countries AS
SELECT
    TRIM(country_name)  AS country,
    COUNT(*)            AS total_titles,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END) AS movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) AS tv_shows
FROM   netflix_titles
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(country, ', ', '","'), '"]'),
    '$[*]' COLUMNS (country_name VARCHAR(200) PATH '$')
) AS countries
WHERE  country != 'Unknown'
GROUP  BY TRIM(country_name)
ORDER  BY total_titles DESC;

-- 9.4  Top genres (properly split)
CREATE OR REPLACE VIEW vw_top_genres AS
SELECT
    TRIM(genre)  AS genre,
    COUNT(*)     AS title_count,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END) AS movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) AS tv_shows
FROM   netflix_titles
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(listed_in, ', ', '","'), '"]'),
    '$[*]' COLUMNS (genre VARCHAR(200) PATH '$')
) AS genres
GROUP  BY TRIM(genre)
ORDER  BY title_count DESC;

-- 9.5  Rating distribution
CREATE OR REPLACE VIEW vw_rating_distribution AS
SELECT
    rating,
    COUNT(*)                                                                    AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM netflix_titles), 2)         AS percentage,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END)                          AS movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END)                          AS tv_shows
FROM   netflix_titles
GROUP  BY rating
ORDER  BY count DESC;

-- To use a view:
-- SELECT * FROM vw_overview;
-- SELECT * FROM vw_top_countries LIMIT 10;
-- SELECT * FROM vw_top_genres    LIMIT 15;
-- SELECT * FROM vw_rating_distribution;
-- SELECT * FROM vw_content_growth;


-- =============================================================================
-- 10.  ADVANCED / BONUS QUERIES
-- =============================================================================

-- 10.1  Which month gets the most content additions? (seasonality)
SELECT
    month_name,
    month_added,
    COUNT(*) AS titles_added
FROM   netflix_titles
WHERE  month_added IS NOT NULL
GROUP  BY month_name, month_added
ORDER  BY titles_added DESC;

-- 10.2  Missing data summary
SELECT
    SUM(CASE WHEN director = 'Unknown' OR director IS NULL THEN 1 ELSE 0 END) AS missing_directors,
    SUM(CASE WHEN cast     = 'Unknown' OR cast     IS NULL THEN 1 ELSE 0 END) AS missing_cast,
    SUM(CASE WHEN country  = 'Unknown' OR country  IS NULL THEN 1 ELSE 0 END) AS missing_country,
    SUM(CASE WHEN rating   IS NULL                         THEN 1 ELSE 0 END) AS missing_rating
FROM netflix_titles;

-- 10.3  Pandemic era comparison (2019 vs 2020 vs 2021)
SELECT
    year_added,
    type,
    COUNT(*) AS titles
FROM   netflix_titles
WHERE  year_added IN (2019, 2020, 2021)
GROUP  BY year_added, type
ORDER  BY year_added, type;

-- 10.4  Single-season vs multi-season TV Shows
SELECT
    CASE
        WHEN duration_value = 1 THEN '1 Season'
        WHEN duration_value = 2 THEN '2 Seasons'
        WHEN duration_value = 3 THEN '3 Seasons'
        ELSE                         '4+ Seasons'
    END        AS season_group,
    COUNT(*)   AS show_count
FROM   netflix_titles
WHERE  type = 'TV Show'
GROUP  BY season_group
ORDER  BY MIN(duration_value);

-- 10.5  Ranked years by total content additions (window function)
SELECT
    year_added,
    COUNT(*)                                        AS total_titles,
    RANK() OVER (ORDER BY COUNT(*) DESC)            AS rank_position
FROM   netflix_titles
WHERE  year_added IS NOT NULL
GROUP  BY year_added
ORDER  BY total_titles DESC;

-- 10.6  Content released in the same year it was added to Netflix
SELECT COUNT(*) AS same_year_additions
FROM   netflix_titles
WHERE  release_year = year_added;

-- 10.7  Top 5 countries with the highest TV Show to Movie ratio
--       Uses JSON_TABLE to correctly split multi-country entries
SELECT
    TRIM(country_name)                                   AS country,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END)   AS tv_shows,
    SUM(CASE WHEN type = 'Movie'   THEN 1 ELSE 0 END)   AS movies,
    ROUND(
        SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) * 1.0
        / NULLIF(SUM(CASE WHEN type = 'Movie' THEN 1 ELSE 0 END), 0), 2
    )                                                    AS tv_to_movie_ratio
FROM   netflix_titles
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(country, ', ', '","'), '"]'),
    '$[*]' COLUMNS (country_name VARCHAR(200) PATH '$')
) AS countries
WHERE  country != 'Unknown'
GROUP  BY TRIM(country_name)
HAVING movies > 10
ORDER  BY tv_to_movie_ratio DESC
LIMIT  5;

-- =============================================================================
-- END OF SCRIPT
-- =============================================================================

