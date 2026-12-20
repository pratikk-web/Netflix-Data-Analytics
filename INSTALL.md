# Netflix Data Analytics Project - Installation Guide

This guide will help you set up the Netflix Data Analytics project on your local machine.

## Prerequisites

- **Python 3.8 or higher** - Download from [python.org](https://www.python.org/downloads/)
- **MySQL 8.0 or higher** - Download from [mysql.com](https://dev.mysql.com/downloads/mysql/)
- **Power BI Desktop** - Download from [powerbi.microsoft.com](https://powerbi.microsoft.com/desktop/)
- **Git** (optional, for version control) - Download from [git-scm.com](https://git-scm.com/)

## Step-by-Step Installation

### 1. Clone or Download the Project

```bash
# If using Git
git clone <repository-url>
cd Netflix-Data-Analytics

# Or download and extract the ZIP file, then navigate to the project directory
```

### 2. Set Up Python Virtual Environment

**Windows:**
```bash
python -m venv venv
venv\Scripts\activate
```

**Mac/Linux:**
```bash
python3 -m venv venv
source venv/bin/activate
```

### 3. Install Python Dependencies

```bash
pip install -r requirements.txt
```

If you encounter any issues, try upgrading pip first:
```bash
pip install --upgrade pip
```

### 4. Set Up MySQL Database

#### 4.1 Start MySQL Server

- **Windows:** Start MySQL service from Services or use MySQL Workbench
- **Mac/Linux:** Start MySQL service using system preferences or command line

#### 4.2 Create Database and Load Data

Open MySQL Command Line Client or MySQL Workbench and execute:

```sql
-- Create the database
CREATE DATABASE netflix_db;
USE netflix_db;
```

Alternatively, you can run the SQL script directly:

```bash
# Using MySQL Command Line
mysql -u root -p < sql/netflix_analysis.sql

# Or from MySQL Command Line Client
source /path/to/sql/netflix_analysis.sql;
```

**Important:** Before running the SQL script, update the file path in `sql/netflix_analysis.sql` (line 29) to match your local directory structure:

```sql
-- Change this line:
LOAD DATA LOCAL INFILE 'C:/Users/YourName/.../cleaned_netflix_titles.csv'

-- To your actual path, for example:
LOAD DATA LOCAL INFILE '../dataset/cleaned_netflix_titles.csv'
```

### 5. Prepare the Dataset

The project requires the Netflix dataset. If you don't have it:

1. Download the Netflix dataset from [Kaggle](https://www.kaggle.com/datasets/shivamb/netflix-shows)
2. Extract the downloaded file
3. Place `netflix_titles.csv` in the `dataset/` folder
4. Run the Jupyter notebook to generate the cleaned dataset

### 6. Run the Jupyter Notebook

```bash
# Start Jupyter Notebook
jupyter notebook

# Navigate to the notebook/ directory
# Open Netflix_Data_Analysis.ipynb
# Run all cells to perform data cleaning and analysis
```

### 7. Open Power BI Dashboard

1. Open Power BI Desktop
2. Click "Open report" or "Get data"
3. Navigate to `powerbi/Netflix_Analytics.pbix`
4. The dashboard will load with all visualizations

## Troubleshooting

### Common Issues

**Issue:** ModuleNotFoundError when running the notebook
```bash
# Solution: Ensure virtual environment is activated and dependencies installed
pip install -r requirements.txt
```

**Issue:** MySQL connection error
```bash
# Solution: Ensure MySQL server is running and credentials are correct
# Check MySQL service status
# Verify username/password in your connection settings
```

**Issue:** File path errors in SQL
```bash
# Solution: Update the file path in sql/netflix_analysis.sql to match your system
# Use forward slashes (/) instead of backslashes (\) for cross-platform compatibility
```

**Issue:** Power BI data source errors
```bash
# Solution: Update data source paths in Power BI Desktop
# Go to Transform Data -> Data Source Settings to update paths
```

### Platform-Specific Notes

**Windows:**
- Ensure Python is added to PATH during installation
- Run Command Prompt/PowerShell as Administrator if needed
- Use backslashes or forward slashes in file paths

**Mac:**
- Install Xcode Command Line Tools if needed: `xcode-select --install`
- Use Homebrew for easier package management
- MySQL might require additional configuration

**Linux:**
- Install system dependencies: `sudo apt-get install python3-pip python3-venv mysql-server`
- Configure MySQL root password during installation

## Verification

To verify your setup is correct:

1. **Python Environment:**
   ```bash
   python --version  # Should show Python 3.8+
   pip list  # Should show all packages from requirements.txt
   ```

2. **MySQL Database:**
   ```sql
   USE netflix_db;
   SELECT COUNT(*) FROM netflix_titles;  # Should return 8807
   ```

3. **Jupyter Notebook:**
   - Open the notebook and run the first cell
   - Should see "Libraries imported successfully!"

4. **Power BI Dashboard:**
   - Open the .pbix file
   - Should see all visualizations with data

## Next Steps

Once setup is complete:

1. Explore the Jupyter notebook for data analysis
2. Run SQL queries in MySQL Workbench for additional insights
3. Interact with the Power BI dashboard
4. Customize the analysis based on your needs

## Additional Resources

- [Python Documentation](https://docs.python.org/3/)
- [Pandas Documentation](https://pandas.pydata.org/docs/)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [Power BI Documentation](https://learn.microsoft.com/power-bi/)
- [Jupyter Notebook Documentation](https://jupyter-notebook.readthedocs.io/)

## Support

If you encounter issues not covered in this guide:

1. Check the README.md for project-specific information
2. Review the error messages carefully
3. Ensure all prerequisites are installed correctly
4. Verify file paths and permissions

## License

This project is created for educational and portfolio purposes.
