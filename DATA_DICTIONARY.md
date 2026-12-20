# Netflix Data Analytics Project - Data Dictionary

This document provides detailed information about the Netflix dataset used in this project, including column descriptions, data types, and business context.

## Dataset Overview

- **Dataset Name:** Netflix Titles Dataset
- **Source:** Kaggle - Netflix Shows Dataset
- **Total Records:** 8,807 titles
- **Total Columns:** 12 original columns (18 after cleaning)
- **Time Period:** 1925-2021
- **Content Types:** Movies and TV Shows

## Column Descriptions

### Original Dataset Columns

| Column Name | Data Type | Description | Business Context | Missing Values |
|-------------|-----------|-------------|------------------|----------------|
| `show_id` | String | Unique identifier for each title | Primary key for identifying individual content items | 0 (0%) |
| `type` | String | Content category: "Movie" or "TV Show" | Distinguishes between different content formats | 0 (0%) |
| `title` | String | Name of the movie or TV show | Display name for content identification | 0 (0%) |
| `director` | String | Director(s) of the content | Key creative personnel, multiple directors separated by ", " | 2,634 (29.91%) |
| `cast` | String | Cast members/actors | Main performers, multiple actors separated by ", " | 825 (9.37%) |
| `country` | String | Country/countries of origin | Production location, multiple countries separated by ", " | 831 (9.44%) |
| `date_added` | String | Date when title was added to Netflix | Content acquisition date, format: "Month Day, Year" | 10 (0.11%) |
| `release_year` | Integer | Original release year of content | When the content was originally produced/released | 0 (0%) |
| `rating` | String | Content rating/age classification | Audience rating (TV-MA, PG-13, etc.) | 4 (0.05%) |
| `duration` | String | Duration of content | Movies: "X min", TV Shows: "X Seasons" | 3 (0.03%) |
| `listed_in` | String | Genres/categories | Content genres, multiple genres separated by ", " | 0 (0%) |
| `description` | String | Brief content description | Synopsis or summary of the content | 0 (0%) |

### Engineered Columns (Added During Cleaning)

| Column Name | Data Type | Description | Purpose |
|-------------|-----------|-------------|---------|
| `date_added_clean` | DateTime | Parsed date from `date_added` | Enables time-based analysis and calculations |
| `duration_value` | Numeric | Extracted numeric value from `duration` | Allows statistical analysis of duration |
| `duration_unit` | String | Extracted unit from `duration` ("min" or "Season(s)") | Distinguishes between movie minutes and TV seasons |
| `year_added` | Integer | Year extracted from `date_added_clean` | Yearly trend analysis |
| `month_added` | Integer | Month number (1-12) from `date_added_clean` | Monthly pattern analysis |
| `month_name` | String | Month name from `date_added_clean` | Readable month labels for visualizations |

## Data Quality Summary

### Missing Values Distribution

```
director:     2,634 (29.91%) - High missing rate, common for anthology content
country:        831 (9.44%)  - Moderate missing rate
cast:           825 (9.37%)  - Moderate missing rate
date_added:      10 (0.11%)  - Very low missing rate
rating:           4 (0.05%)  - Very low missing rate
duration:         3 (0.03%)  - Very low missing rate
```

### Data Cleaning Strategy

- **Missing Categorical Values:** Replaced with "Unknown" to maintain data integrity
- **Missing Dates:** Filled with placeholder dates for analysis continuity
- **Missing Duration:** Handled with default values (0 for numeric, "Unknown" for text)
- **Text Standardization:** Removed whitespace and standardized column names
- **Duplicate Records:** Verified and confirmed no duplicates exist

## Rating System

### Content Rating Categories

| Rating | Description | Target Audience |
|--------|-------------|-----------------|
| TV-MA | Mature Audience Only | Adults 17+ |
| TV-14 | Parents Strongly Cautioned | Children 14+ |
| TV-PG | Parental Guidance Suggested | Children 8+ |
| R | Restricted | Adults 17+ (Movies) |
| PG-13 | Parents Strongly Cautioned | Children 13+ (Movies) |
| TV-Y7 | Directed to Older Children | Children 7+ |
| TV-Y | All Children | Children 2-6 |
| PG | Parental Guidance Suggested | All ages (Movies) |
| TV-G | General Audience | All ages |
| NR | Not Rated | Unrated content |
| G | General Audiences | All ages (Movies) |
| TV-Y7-FV | Fantasy Violence | Children 7+ |
| NC-17 | Adults Only | Adults 18+ (Movies) |
| UR | Unrated | Unrated content |

## Genre Categories

### Primary Genre Groups

The `listed_in` column contains multiple genres per title. Common genre categories include:

**Movies:**
- International Movies
- Dramas
- Comedies
- Action & Adventure
- Documentaries
- Horror Movies
- Thrillers
- Romantic Movies
- Sci-Fi & Fantasy
- Children & Family Movies

**TV Shows:**
- International TV Shows
- TV Dramas
- TV Comedies
- Crime TV Shows
- Kids' TV
- Docuseries
- Reality TV
- Anime Series
- British TV Shows
- Spanish-Language TV Shows

## Country Analysis

### Top Content-Producing Countries

| Rank | Country | Total Titles | Primary Content Type |
|------|---------|--------------|---------------------|
| 1 | United States | 3,689 | Movies |
| 2 | India | 1,046 | Movies |
| 3 | United Kingdom | 804 | Mixed |
| 4 | Canada | 445 | Mixed |
| 5 | France | 393 | Movies |
| 6 | Japan | 318 | TV Shows |
| 7 | Spain | 232 | Mixed |
| 8 | South Korea | 231 | TV Shows |
| 9 | Germany | 226 | Mixed |
| 10 | Mexico | 169 | Mixed |

## Duration Statistics

### Movie Duration (Minutes)

- **Mean:** 99.58 minutes
- **Median:** 98 minutes
- **Standard Deviation:** 28.29 minutes
- **Range:** 3-312 minutes
- **Most Common:** 90-99 minutes

### TV Show Seasons

- **Mean:** 1.76 seasons
- **Median:** 1 season
- **Most Common:** 1 season (single-season shows)
- **Range:** 1-16 seasons

## Temporal Analysis

### Release Year Distribution

- **Earliest:** 1925
- **Latest:** 2021
- **Peak Years:** 2018 (1,147 titles), 2017 (1,032 titles), 2019 (1,030 titles)
- **Median:** 2017

### Netflix Addition Timeline

- **Earliest Addition:** 2008
- **Peak Addition Year:** 2019 (2,016 titles)
- **Growth Period:** 2016-2019 showed rapid content expansion

## Data Relationships

### Key Relationships for Analysis

1. **Type ↔ Duration:** Movies use minutes, TV Shows use seasons
2. **Country ↔ Type:** Different countries specialize in different content types
3. **Rating ↔ Type:** TV shows have different rating patterns than movies
4. **Release Year ↔ Date Added:** Shows lag between production and Netflix acquisition
5. **Genre ↔ Country:** Cultural preferences in content production

## Data Usage Guidelines

### Recommended Analysis Approaches

1. **Content Type Analysis:** Always separate Movies and TV Shows for duration analysis
2. **Time Series Analysis:** Use `year_added` for Netflix growth trends, `release_year` for content production trends
3. **Genre Analysis:** Split comma-separated values before aggregation
4. **Country Analysis:** Handle multi-country entries by splitting and counting separately
5. **Missing Data:** Consider "Unknown" values separately in analysis

### Limitations and Considerations

- **Self-Reported Data:** Dataset may not represent complete Netflix catalog
- **Temporal Bias:** Data snapshot from specific time period (2021)
- **Geographic Bias:** Over-representation of certain countries
- **Category Overlap:** Some titles may fit multiple genres
- **Rating Consistency:** Rating systems may vary by country/region

## Data Source Attribution

- **Original Dataset:** Netflix Titles Dataset from Kaggle
- **Dataset Contributor:** Shivam Bansal
- **Last Updated:** 2021
- **License:** CC0: Public Domain

## Contact and Support

For questions about data interpretation or issues with the dataset, refer to:
- Project README.md for analysis methodology
- INSTALL.md for setup instructions
- Original Kaggle dataset page for source information

---

**Document Version:** 1.0  
**Last Updated:** August 2026  
**Project:** Netflix Data Analytics  
**Author:** Pratik Bhosale
