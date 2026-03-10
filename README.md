# 👥 HR Employee Data Analysis — SQL Project

An end-to-end SQL data analysis project exploring workforce metrics, salary patterns, attrition trends, and performance insights using a relational HR database.

---

## 🧠 Problem Statement

Human Resources teams generate enormous amounts of data — but raw data alone doesn't drive decisions. This project uses **SQL queries across 4 related tables** to extract actionable insights on headcount, compensation equity, employee attrition, and performance ratings for a fictional company with 30 employees across 8 departments.

---

## 📁 Project Structure

```
hr-sql-analysis/
│
├── sql/
│   ├── 01_schema_and_data.sql     # Table creation + INSERT statements (MySQL)
│   └── 02_analysis_queries.sql    # 17 analytical SQL queries
│
├── src/
│   └── run_analysis.py            # Executes queries & generates visualizations
│
├── data/
│   └── hr_analytics.db            # SQLite database (auto-generated)
│
├── outputs/
│   ├── 01_workforce_overview.png
│   ├── 02_salary_analysis.png
│   ├── 03_pay_equity.png
│   ├── 04_attrition_analysis.png
│   └── 05_performance_analysis.png
│
└── README.md
```

---

## 🗄️ Database Schema

**4 Tables — Fully Normalized (3NF)**

```
departments        employees
──────────         ──────────────
dept_id (PK)  ←── dept_id (FK)
dept_name          emp_id (PK)
location           first_name, last_name
manager_id         gender, age, job_title
                   hire_date, employment_status
                   education, city
                        │
              salaries   │   performance_reviews
              ────────   │   ───────────────────
              emp_id (FK)┘   emp_id (FK)
              base_salary    review_year
              bonus          rating (1–5)
              year           promotion
```

---

## 🔍 SQL Queries Covered

| # | Query | Concepts Used |
|---|---|---|
| 1 | Headcount by department & gender | GROUP BY, CASE WHEN, COUNT |
| 2 | Employment status breakdown | Window functions, percentage |
| 3 | Education level vs salary | JOIN, GROUP BY, AVG |
| 4 | Salary stats per department | Multi-table JOIN, MIN/MAX/AVG |
| 5 | Top 5 highest paid employees | ORDER BY, LIMIT, computed columns |
| 6 | Gender pay gap analysis | CASE WHEN, GROUP BY, AVG |
| 7 | Salary vs performance rating | CASE bands, multi-table JOIN |
| 8 | Attrition rate by department | Conditional aggregation, percentage |
| 9 | Tenure of active vs departed | DATEDIFF, GROUP BY |
| 10 | Attrition by age group | Age banding, conditional count |
| 11 | Performance rating by department | JOIN, AVG, MAX, MIN |
| 12 | Promotion-eligible employees | Multi-condition WHERE, tenure calc |
| 13 | Low performers at risk | WHERE filter, multi-table JOIN |
| 14 | Department compensation budget | SUM, aggregation |
| 15 | Salary rank within department | **RANK() OVER PARTITION BY** |
| 16 | Employees above dept avg salary | **Subquery / Derived table** |
| 17 | Full employee report | 4-table JOIN |

---

## 📈 Visualizations

### Workforce Overview
![Workforce](outputs/01_workforce_overview.png)

### Salary Analysis
![Salary](outputs/02_salary_analysis.png)

### Pay Equity (Gender & Education)
![Pay Equity](outputs/03_pay_equity.png)

### Attrition Analysis
![Attrition](outputs/04_attrition_analysis.png)

### Performance Analysis
![Performance](outputs/05_performance_analysis.png)

---

## 🔍 Key Insights

- **Finance & Engineering** departments have the highest average salaries
- A **gender pay gap exists** — male employees earn ~12% more on average
- **PhD holders** command significantly higher salaries than Bachelor's degree holders
- **Sales department** has the highest attrition rate at ~25%
- **Under-30 employees** show a higher tendency to resign
- **9 employees** are eligible for promotion based on performance rating ≥ 4.5

---

## ⚙️ How to Run

### Option 1 — MySQL/PostgreSQL
```bash
# Run schema and data setup
mysql -u root -p < sql/01_schema_and_data.sql

# Run analysis queries
mysql -u root -p hr_analytics < sql/02_analysis_queries.sql
```

### Option 2 — Python (SQLite, no server needed)
```bash
pip install pandas matplotlib seaborn
python src/run_analysis.py
```

---

## 🛠️ Tech Stack

- **SQL** (MySQL syntax) — schema design, complex queries, window functions
- **SQLite** — lightweight execution for demo purposes
- **Python + Pandas** — query execution & data wrangling
- **Matplotlib + Seaborn** — result visualization

---

## 💡 Business Recommendations

1. **Investigate Sales attrition** — 25% rate signals compensation or culture issues
2. **Address gender pay gap** — especially in Engineering and Finance
3. **Fast-track 9 high performers** identified as promotion-eligible
4. **Early career retention programs** needed for under-30 employees

---

## 🙋 Author

**Raghu**  
B.Tech — Computer Science & Data Science  
Vidya Jyothi Institute of Technology, Hyderabad

---

⭐ If you found this project useful, consider starring the repository!
