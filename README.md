🎬 Netflix Data Analytics Project
📌 Project Overview
The Netflix Data Analytics Project is an end-to-end data analytics project designed to analyze Netflix's content library and uncover meaningful insights about movies and TV shows.
The project uses Python, Jupyter Notebook, MySQL, and Power BI to perform data cleaning, exploratory data analysis, SQL-based analysis, and interactive dashboard development.
The main objective is to understand Netflix's content distribution, growth trends, genres, ratings, countries, release years, and other important characteristics of its content catalog.
________________________________________
🎯 Project Objectives
The key objectives of this project are:
•	Analyze the Netflix content catalog.
•	Clean and preprocess the raw dataset.
•	Perform Exploratory Data Analysis (EDA).
•	Compare Movies and TV Shows.
•	Analyze content growth over the years.
•	Identify the most common genres.
•	Analyze content ratings.
•	Identify countries contributing the most content.
•	Analyze movie durations and TV show seasons.
•	Perform business-oriented analysis using SQL.
•	Build an interactive and well-designed Power BI dashboard.
•	Generate meaningful insights from the data.
________________________________________
🛠️ Technologies & Tools
Technology	Purpose
Python	Data cleaning and analysis
Jupyter Notebook	EDA and data visualization
Pandas	Data manipulation
NumPy	Numerical analysis
Matplotlib	Data visualization
Seaborn	Statistical visualization
SciPy	Advanced statistical analysis
MySQL	SQL-based data analysis
Power BI	Interactive dashboard
Git & GitHub	Version control and project hosting
________________________________________
📂 Project Structure
Netflix-Data-Analytics/
│
├── 📁 dataset/
│   ├── netflix_titles.csv
│   ├── cleaned_netflix_titles.csv
│   └── netflix_titles_cleaned_final.csv  ← source dataset
│
├── 📁 notebook/
│   └── Netflix_Data_Analysis.ipynb
│
├── 📁 sql/
│   └── netflix_analysis.sql
│
├── 📁 powerbi/
│   └── Netflix_Analytics.pbix
│
├── 📁 screenshots/
│   ├── Content_Insights.png
│   ├── Dashboard.png
│   └── Geographic_Analysis.png
│
├── 📄 ARCHITECTURE.md
├── 📄 DATA_DICTIONARY.md
├── 📄 INSTALL.md
├── 📄 CHANGELOG.md
├── 📄 POWERBI_FIX_GUIDE.md
│
├── 📄 validate_data.py
├── 📄 requirements.txt
├── 📄 .gitignore
└── 📄 LICENSE
________________________________________
📊 Dataset
The project uses a Netflix titles dataset containing information about movies and TV shows available on the platform.
Important Columns
Column	Description
show_id	Unique identifier for each title
type	Movie or TV Show
title	Name of the content
director	Director of the content
cast	Cast members
country	Country associated with the content
date_added	Date when the title was added
release_year	Original release year
rating	Content rating
duration	Movie duration or number of TV seasons
listed_in	Genre/category
description	Description of the title
________________________________________
🔄 Project Workflow
Raw Netflix Dataset
        │
        ▼
Data Loading
        │
        ▼
Data Understanding
        │
        ▼
Data Cleaning
        │
        ▼
Exploratory Data Analysis
        │
        ▼
Data Visualization
        │
        ▼
MySQL Data Analysis
        │
        ▼
Power BI Data Modeling
        │
        ▼
Interactive Dashboard
        │
        ▼
Business Insights
________________________________________
🐍 1. Data Cleaning & Preparation
Data cleaning and preprocessing are performed using Python and Pandas inside the Jupyter Notebook.
Major cleaning steps include:
•	Loading the raw dataset.
•	Checking dataset dimensions.
•	Inspecting column names and data types.
•	Identifying missing values.
•	Detecting and removing duplicate records.
•	Converting date_added into a proper date format.
•	Extracting year and month from date_added.
•	Cleaning text-based columns.
•	Handling missing values appropriately.
•	Processing the duration column.
•	Validating the cleaned dataset.
•	Exporting the cleaned dataset for further analysis.
________________________________________
📈 2. Exploratory Data Analysis
The Jupyter Notebook is used to explore the Netflix dataset and identify patterns and trends.
Key analysis areas:
🎬 Movies vs TV Shows
Analyze the distribution of Movies and TV Shows in the Netflix catalog.
📅 Content Growth
Analyze how the number of titles added to Netflix has changed over time.
🌎 Country Analysis
Identify the countries contributing the highest number of titles.
🎭 Genre Analysis
Identify the most common genres and categories available on Netflix.
🔞 Rating Analysis
Analyze the distribution of content ratings.
⏱️ Duration Analysis
Analyze movie durations and the number of seasons for TV Shows.
📆 Release Year Analysis
Analyze the distribution of content based on its original release year.
🔗 Advanced Analytics
• Correlation analysis between numerical features
• Content diversity metrics using Shannon entropy
• Acquisition lag analysis (time between release and Netflix addition)
• Genre-rating relationship analysis
________________________________________
🗄️ 3. SQL Analysis
The cleaned dataset is also analyzed using MySQL.
SQL queries are designed to answer important business questions such as:
•	What is the total number of titles?
•	How many Movies and TV Shows are available?
•	Which year has the highest number of titles?
•	What are the most common ratings?
•	Which countries produce the most content?
•	What are the most common genres?
•	How does content distribution vary by year?
•	Which countries have the highest number of Movies?
•	Which countries have the highest number of TV Shows?
•	How has Netflix's content library changed over time?
The SQL queries are stored in:
sql/netflix_analysis.sql
________________________________________
📊 4. Power BI Dashboard
The cleaned dataset is used to create an interactive Netflix Content Analytics Dashboard in Power BI.
Dashboard Page 1 — Netflix Overview
The overview dashboard contains:
•	Total Titles
•	Total Movies
•	Total TV Shows
•	Total Countries
•	Movies vs TV Shows
•	Content Added Over Time
•	Top Genres
•	Rating Distribution
•	Top Countries
________________________________________
Dashboard Page 2 — Geographic Analysis
This page focuses on geographical trends.
Visualizations include:
•	World Map of Netflix Content
•	Top 10 Countries
•	Country-wise Content Distribution
•	Movies by Country
•	TV Shows by Country
________________________________________
Dashboard Page 3 — Content Insights
This page provides detailed content-level analysis.
Visualizations include:
•	Genre Distribution
•	Rating Distribution
•	Movie Duration Analysis
•	TV Show Season Distribution
•	Release Year Analysis
•	Content Type Trends
________________________________________
🎛️ Interactive Filters
The dashboard includes interactive slicers such as:
•	Content Type
•	Release Year
•	Rating
•	Country
•	Genre
These filters allow users to dynamically explore the Netflix dataset.
________________________________________
📌 Key Business Questions
The project aims to answer the following questions:
1.	What is the total number of titles available in the dataset?
2.	Are Movies or TV Shows more common?
3.	How has Netflix's content library changed over time?
4.	Which countries contribute the most content?
5.	Which genres dominate the Netflix catalog?
6.	Which ratings are most frequently assigned?
7.	Which years experienced the highest content additions?
8.	What is the typical duration of Netflix movies?
9.	How are TV Shows distributed by number of seasons?
10.	What major trends can be identified from the Netflix content library?
________________________________________
💡 Business Insights
The final analysis will generate insights that can help understand:
•	Netflix's content acquisition trends.
•	Differences between Movies and TV Shows.
•	Major content-producing countries.
•	Popular content categories.
•	Audience rating patterns.
•	Changes in content strategy over time.
•	Geographic distribution of Netflix content.
Note: Final numerical insights will be generated from the cleaned dataset during the analysis rather than being manually assumed.
________________________________________
📸 Dashboard Preview

**Page 1 — Netflix Overview**
![Netflix Overview Dashboard](screenshots/Dashboard.png)

**Page 2 — Geographic Analysis**
![Geographic Analysis Dashboard](screenshots/Geographic_Analysis.png)

**Page 3 — Content Insights**
![Content Insights Dashboard](screenshots/Content_Insights.png)
________________________________________
🚀 Future Improvements
The project can be extended by adding:
•	Netflix user/viewership data.
•	Revenue analysis.
•	Viewer ratings.
•	Recommendation system.
•	Genre popularity prediction.
•	Machine Learning-based content analysis.
•	Time-series forecasting.
•	NLP-based analysis of movie descriptions.
•	Sentiment analysis of descriptions/reviews.
•	Real-time data integration with Netflix API.
•	Automated data pipeline with Airflow.
•	Cloud deployment (AWS/GCP).
•	Advanced ML models for content classification.
________________________________________
📚 Skills Demonstrated
This project demonstrates practical skills in:
•	Data Cleaning
•	Data Preprocessing
•	Exploratory Data Analysis
•	Data Visualization
•	Python
•	Pandas
•	NumPy
•	SciPy
•	SQL
•	MySQL
•	Power BI
•	DAX
•	Data Modeling
•	Dashboard Development
•	Business Intelligence
•	Data Storytelling
•	Statistical Analysis
•	Error Handling
•	Documentation
•	Version Control
________________________________________
📚 Documentation
The project includes comprehensive documentation:
•	README.md - Project overview and setup guide
•	INSTALL.md - Detailed installation instructions
•	DATA_DICTIONARY.md - Complete data schema documentation
•	CHANGELOG.md - Version history and updates
•	ARCHITECTURE.md - System architecture and design patterns
________________________________________
🚀 Quick Start
1. Clone the repository
2. Install dependencies: `pip install -r requirements.txt`
3. Run the Jupyter Notebook: `jupyter notebook notebook/Netflix_Data_Analysis.ipynb`
4. Follow the analysis cells sequentially
5. For SQL analysis, set up MySQL and import the cleaned dataset:
   - Open MySQL Workbench and run `sql/netflix_analysis.sql`
   - The script loads `dataset/netflix_titles_cleaned_final.csv` automatically
6. Open the Power BI dashboard in Power BI Desktop
For detailed setup instructions, see INSTALL.md
________________________________________
👨‍💻 Author
Pratik Bhosale
B.Tech — Computer Science & Engineering
Skills
Python SQL MySQL Power BI Excel Pandas NumPy Data Analytics
________________________________________
⭐ Project Goal
The goal of this project is to demonstrate an end-to-end data analytics workflow, starting from raw data and ending with an interactive business intelligence dashboard.
DATA → ANALYSIS → INSIGHTS → DASHBOARD → DECISIONS
________________________________________
📜 License
This project is created for educational and portfolio purposes.

