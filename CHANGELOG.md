# Netflix Data Analytics Project - Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [3.0.0] - 2026-09-04

### Fixed
- **SQL** — `LINES TERMINATED BY '\r\n'` (was `'\n'`, caused trailing `\r` corruption on Windows)
- **SQL** — Replaced hard-coded personal file path with portable relative path
- **SQL** — Updated `LOAD DATA` to reference `netflix_titles_cleaned_final.csv` (correct source)
- **SQL** — Query 7.6: added missing `AND duration_unit IN ('Season', 'Seasons')` filter
- **SQL** — Query 10.7: now uses `JSON_TABLE` to correctly split multi-country entries
- **README** — Fixed 3 broken screenshot image links (dash.png → dashboard.png, etc.)
- **README** — Updated project structure to reflect actual filenames in dataset/ and screenshots/
- **README** — Improved Quick Start step 5 with specific SQL instructions

### Added
- **SQL** — 5 strategic indexes (`idx_type`, `idx_year_added`, `idx_release_year`, `idx_rating`, `idx_country`)
- **SQL** — Section 9 replaced with 5 reusable SQL VIEWs (`vw_overview`, `vw_content_growth`, `vw_top_countries`, `vw_top_genres`, `vw_rating_distribution`)
- **LICENSE** — Added MIT License file (was referenced in README but missing)
- **POWERBI_FIX_GUIDE.md** — Step-by-step guide to fix 4 confirmed Power BI dashboard issues
- **validate_data.py** — Automated data quality validation script (17 checks, all passing)

---

## [2.0.0] - 2026-08-27

### Added
- **Project Reproducibility**
  - Added `requirements.txt` with all Python dependencies and version numbers
  - Created comprehensive `.gitignore` for version control best practices
  - Added detailed `INSTALL.md` with step-by-step setup instructions
  - Created `DATA_DICTIONARY.md` with complete column descriptions and data quality information

- **Documentation Improvements**
  - Enhanced README with clearer structure and professional formatting
  - Added data quality summary and missing value analysis
  - Included business context for all analytical components
  - Added troubleshooting section in installation guide

- **Code Quality**
  - Fixed hard-coded file paths in SQL file with user-friendly comments
  - Improved path handling for cross-platform compatibility
  - Added inline documentation for complex SQL queries

- **Project Structure**
  - Standardized directory structure for better organization
  - Added placeholder files for git tracking
  - Improved file naming conventions

### Changed
- Updated SQL file path handling to be more user-friendly
- Enhanced data cleaning documentation with specific strategies
- Improved error handling guidance in installation instructions

### Fixed
- Hard-coded file paths in SQL analysis file
- Missing environment setup documentation
- Lack of reproducibility instructions

## [1.0.0] - 2026-08-15

### Added
- **Initial Project Release**
  - Complete Netflix dataset analysis using Python and Pandas
  - Comprehensive data cleaning and preprocessing pipeline
  - Exploratory data analysis with multiple visualization types
  - MySQL database integration with analytical queries
  - Interactive Power BI dashboard with 3 pages
  - Detailed project documentation in README.md

- **Data Analysis Components**
  - Content type analysis (Movies vs TV Shows)
  - Temporal analysis (content growth over years)
  - Geographic analysis (country-wise content distribution)
  - Genre analysis (most common categories)
  - Rating analysis (audience classification)
  - Duration analysis (movie length and TV show seasons)
  - Director analysis (top content creators)

- **Technical Implementation**
  - Jupyter Notebook with a structured analysis workflow
  - Data cleaning with missing value handling
  - Feature engineering (date extraction, duration parsing)
  - Statistical analysis and visualization
  - SQL database schema and data loading
  - Power BI data modeling and dashboard creation

- **Documentation**
  - Comprehensive README with project overview
  - Workflow documentation
  - Technology stack description
  - Business insights and key findings
  - Dashboard screenshots and descriptions

## [Unreleased]

### Planned
- Further advanced analytics
- Machine learning components (content classification, recommendation system)
- Automated pipeline scripts
- Web-based dashboard alternative (Streamlit/Dash)
- API integration for live data updates
- Unit tests for data validation
- CI/CD pipeline setup

---

## Version History Summary

- **2.0.0** - Enhanced reproducibility, documentation, and project structure
- **1.0.0** - Initial release with complete end-to-end analytics pipeline

## Project Statistics

- **Total Files:** 15+
- **Lines of Code:** 2,000+
- **Documentation Pages:** 5
- **SQL Queries:** Business and advanced analytical queries
- **Visualizations:** 30+
- **Dashboard Pages:** 3
- **Analysis Dimensions:** 12

## Contributors

- **Pratik Bhosale** - Project Lead, Data Analyst, Developer

## License

This project is created for educational and portfolio purposes.

---

**Note:** For detailed information about each version, please refer to the specific version sections above or check the commit history in version control.
