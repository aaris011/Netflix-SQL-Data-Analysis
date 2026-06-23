# 🎬 Netflix Data Analysis Using SQL

<div align="center">

![Netflix](https://img.shields.io/badge/Netflix-E50914?style=for-the-badge&logo=netflix&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

*Transforming raw Netflix catalog data into actionable business insights using SQL*

</div>

---

## 📌 Project Overview

This project performs an end-to-end exploratory and analytical study of the **Netflix Movies and TV Shows** dataset using SQL. By applying a range of SQL techniques — from basic aggregations to advanced window functions — the project surfaces meaningful patterns in Netflix's content library: what gets made, where it comes from, who directs it, and how the platform has evolved over time.

> **Goal:** Answer 20 business-oriented questions that provide a clear picture of Netflix's content strategy, geographic reach, audience targeting, and growth trajectory.

---

## 📂 Project Structure

```
Netflix-SQL-Data-Analysis/
│
├── 📁 dataset/
│   └── netflix_titles.csv          # Raw Netflix dataset (Kaggle)
│
├── 📁 queries/
│   └── Netflix_SQL_Project.sql     # All 20 SQL queries with comments
│
├── 📁 screenshots/
│   ├── 01_total_records.png
│   ├── 02_movies_vs_tvshows.png
│   ├── ...
│   └── 20_oldest_titles.png        # Output screenshots for each query
│
├── insights.txt                    # Summary of key findings
└── README.md                       # Project documentation
```

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| **MySQL Workbench** | Query execution and database management |
| **SQL** | Core language for data analysis |
| **Netflix Dataset (Kaggle)** | Source data — movies and TV shows catalog |
| **Microsoft Excel** | Dataset inspection and pre-processing |
| **Git & GitHub** | Version control and project hosting |

---

## 📊 SQL Concepts Applied

<table>
<tr>
<td valign="top">

**Core SQL**
- `SELECT` with filtering
- `WHERE` clause
- `ORDER BY` (ASC/DESC)
- `GROUP BY` aggregation
- `LIMIT` for top-N queries
- `DISTINCT` for unique counts

</td>
<td valign="top">

**Aggregate Functions**
- `COUNT()` — record totals
- `AVG()` — average calculations
- `MAX()` / `MIN()` — extremes

</td>
<td valign="top">

**Advanced SQL**
- Window Functions (`RANK()`)
- String Functions
- Date Functions
- Subqueries

</td>
</tr>
</table>

---

## ❓ Business Questions Solved

| # | Question | SQL Concept |
|---|----------|-------------|
| 1 | Total number of records in the dataset | `COUNT(*)` |
| 2 | Movies vs TV Shows distribution | `GROUP BY`, `COUNT()` |
| 3 | Top countries by content count | `GROUP BY`, `ORDER BY`, `LIMIT` |
| 4 | Top directors by number of titles | `GROUP BY`, `COUNT()`, `ORDER BY` |
| 5 | Content rating distribution | `GROUP BY`, `COUNT()` |
| 6 | Content released by year | `GROUP BY`, Date Functions |
| 7 | Percentage of Movies and TV Shows | `COUNT()`, arithmetic |
| 8 | Country ranking using Window Functions | `RANK() OVER()` |
| 9 | Average release year across catalog | `AVG()` |
| 10 | Monthly content additions | `GROUP BY`, Date Functions |
| 11 | Movies released after 2015 | `WHERE`, `COUNT()` |
| 12 | Titles sorted alphabetically | `ORDER BY ASC` |
| 13 | Number of unique ratings | `COUNT(DISTINCT)` |
| 14 | Average movie duration | `AVG()`, String Functions |
| 15 | Latest releases on the platform | `ORDER BY DESC`, `LIMIT` |
| 16 | Movies and TV Shows by rating | `GROUP BY`, multi-column |
| 17 | Longest movie available | `MAX()`, `ORDER BY` |
| 18 | Top genres by content count | `GROUP BY`, `ORDER BY` |
| 19 | Content count by decade | Date Functions, `GROUP BY` |
| 20 | Oldest titles in the catalog | `MIN()`, `ORDER BY` |

---

## 📈 Key Insights

### 🎥 Content Composition
- **Movies dominate** Netflix's library, significantly outnumbering TV Shows in raw volume.
- The catalog spans **multiple decades**, from classic films to very recent releases.

### 🌍 Geographic Reach
- The **United States** contributes the highest volume of content by a wide margin.
- **India and Japan** are among the leading international content-producing countries, reflecting Netflix's push into global markets.

### 🎭 Genres & Ratings
- **TV-MA** and **TV-14** are the most common audience ratings, indicating a primary focus on mature and teen audiences.
- **Drama** and **International Movies** are the most prevalent genres, suggesting strong demand for character-driven and culturally diverse content.

### 📅 Growth & Trends
- Netflix experienced **significant content growth post-2015**, reflecting major investment in original programming.
- Monthly addition patterns reveal **seasonal spikes**, particularly around Q4.
- Most movies in the catalog are **feature-length films**, with the longest titles extending well beyond 2 hours.

### 🔍 Analytical Highlights
- **Window functions** effectively ranked countries by content volume, enabling comparative analysis without losing detail.
- **Date functions** unlocked decade-level and month-level trend analysis, revealing the platform's historical content evolution.

---

## 💡 Sample Query Preview

```sql
-- Q8: Country Ranking Using Window Functions
SELECT
    country,
    COUNT(*) AS total_titles,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS country_rank
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
ORDER BY country_rank
LIMIT 10;
```

```sql
-- Q19: Content Count by Decade
SELECT
    CONCAT(FLOOR(release_year / 10) * 10, 's') AS decade,
    COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY decade
ORDER BY decade;
```

---

## 📷 Screenshots

Query output screenshots are available in the [`/screenshots`](./screenshots/) folder — one PNG per query, named and numbered to match the business questions above.

---

## 🚀 Skills Demonstrated

```
✅ SQL Query Design & Optimization
✅ Data Cleaning & Preprocessing
✅ Exploratory Data Analysis (EDA)
✅ Aggregate & Window Functions
✅ Business Problem Framing
✅ Analytical Thinking & Pattern Recognition
✅ Data Storytelling via Insights
✅ Version Control with Git & GitHub
```

---

## 📁 Dataset

**Source:** [Netflix Movies and TV Shows — Kaggle](https://www.kaggle.com/datasets/shivamb/netflix-shows)

The dataset contains metadata on 8,000+ titles available on Netflix, including type, title, director, cast, country, date added, release year, rating, duration, and genre.

---

## 🔧 How to Run

1. **Clone the repository**
   ```bash
   git clone https://github.com/aaris011/Netflix-SQL-Data-Analysis.git
   cd Netflix-SQL-Data-Analysis
   ```

2. **Set up the database**
   - Open MySQL Workbench
   - Create a new schema: `CREATE DATABASE netflix_db;`
   - Import `dataset/netflix_titles.csv` using the Table Data Import Wizard

3. **Run the queries**
   - Open `queries/Netflix_SQL_Project.sql` in MySQL Workbench
   - Execute individual queries or run all at once

---

## 👨‍💻 Author

**Md Aaris**

<div>

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/md-aaris-65b4b9337)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/aaris011)

</div>

---

<div align="center">

⭐ **If you found this project helpful, give it a star — it helps others discover it!** ⭐

*Built with curiosity and SQL — one query at a time.*

</div>
