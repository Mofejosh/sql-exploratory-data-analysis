# SQL Exploratory Data Analysis – World Layoffs Dataset

## Project Overview

This project uses **MySQL** to perform Exploratory Data Analysis (EDA) on a global layoffs dataset. The objective is to investigate workforce reduction trends, identify patterns across companies and industries, and uncover insights into how layoffs changed over time.

Using SQL queries, I explored the scale and distribution of layoffs across different companies, countries, industries, company stages and years.

## Project Objectives

- Identify companies with the highest number of layoffs.
- Explore layoffs across different industries and countries.
- Analyse yearly and monthly layoff trends.
- Investigate companies that laid off their entire workforce.
- Calculate cumulative layoffs over time.
- Rank companies by the number of employees laid off each year.

## Tools & Technologies

- **MySQL**
- SQL
- Common Table Expressions (CTEs)
- Window Functions
- Aggregate Functions

## Analysis Performed

### 1. Initial Data Exploration
- Identified the maximum number of layoffs recorded.
- Examined the highest percentage of workforce laid off.
- Investigated companies where 100% of employees were laid off.
- Explored the date range covered by the dataset.

### 2. Layoffs by Company
- Calculated total layoffs for each company.
- Ranked companies based on the number of employees laid off.
- Investigated companies with the highest funding among those that laid off their entire workforce.

### 3. Layoffs by Industry and Country
- Aggregated layoffs by industry to identify the sectors most affected.
- Compared total layoffs across countries.
- Explored how layoffs were distributed across different company stages.

### 4. Time-Based Analysis
- Analysed total layoffs by year.
- Grouped layoffs by month to identify trends over time.
- Calculated rolling totals to examine the cumulative progression of layoffs.

### 5. Company Ranking Analysis
- Used Common Table Expressions to organise complex queries.
- Applied `DENSE_RANK()` to rank companies by layoffs within each year.
- Identified the top five companies with the highest layoffs for each year.

## SQL Skills Demonstrated

| SQL Concept | Application |
|---|---|
| `SELECT` | Extracting relevant data |
| `WHERE` | Filtering records |
| `GROUP BY` | Aggregating layoffs |
| `ORDER BY` | Sorting results |
| Aggregate functions | Calculating totals and maximum values |
| `YEAR()` | Extracting years from dates |
| `SUBSTRING()` | Grouping dates by month |
| CTEs | Structuring complex queries |
| `SUM() OVER()` | Calculating rolling totals |
| `DENSE_RANK()` | Ranking companies within each year |
| Window Functions | Performing advanced analytical queries |

## Key Learning Outcomes

This project strengthened my ability to:

- Use SQL to investigate real-world datasets.
- Identify patterns and trends through data aggregation.
- Analyse data across multiple dimensions.
- Apply CTEs and window functions to solve more complex analytical problems.
- Calculate rolling totals and rank records using SQL.
- Translate raw data into meaningful analytical questions and insights.

## Repository Contents

- `EXPLORATORY DATA ANALYSIS CODE.sql` – SQL queries used to explore and analyse the layoffs dataset.

## How to Use This Project

1. Set up a MySQL database.
2. Ensure the cleaned dataset is available in a schema named `world_layoffs`.
3. Ensure the cleaned table is named `layoffs_staging2`.
4. Open `EXPLORATORY DATA ANALYSIS CODE.sql` in MySQL Workbench or another compatible MySQL client.
5. Execute the queries to explore the dataset and reproduce the analysis.

**Note:** The cleaned dataset is expected to come from the SQL Data Cleaning project. It is not included in this repository.

