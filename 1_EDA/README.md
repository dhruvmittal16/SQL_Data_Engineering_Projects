# Exploratory Data Analysis w/SQL: Job Market Analysis

![Project 1 Overview](../Images/1_1_Project1_EDA.png)

A SQL Project analyzing the data engineer job market
using real world posting data. It demonstrates my ability to
**write production-quality analytical SQL, design efficient queries and turn business questions into data-driven insights.**

## Executive Summary

- ✅ **Project Scope:** Built **3 analytical queries** that answers key questions related data engineer job market.
- ✅ **Data Modeling:** Used **multi-table joins** across fact and dimension tables to extract insights.
- ✅ **Analytics:** Applied **aggregations, filtering and sorting** to find top skills by demand, salary and overall value.
- ✅ **Outcomes:** Delivered **actionable insights** on SQL/Python dominance, cloud trends as well as salary patterns.

If you short on time, please review these:

1. [`01_top_demanded_skills.sql`](./01_top_demanded_skills.sql)- skills demand analysis in India using multi-table joins
2. [`02_top_paying_skills.sql`](./02_top_paying_skills.sql)- salary analysis in India using aggregations
3. [`03_optimal_skills.sql`](./03_optimal_skills.sql)- optimal skills/salary combination query

## Problem & Context

Job Market Analysts need to answer questions like-

- 🎯 **Most in-demand:** Which skills are most in-demand for Data Engineers in India?
- 💰 **Highest Paid:** Which skills fetch a Data Enginner candidate the highest salary in India?
- ⚖️ **Best trade-off:** Which optimal skill set balances the demand and compensation?

This project analyses a **Data Warehouse** built using a star-schema design. The warehouse consists of the following structure:

![Data Warehouse](../Images/1_2_Data_Warehouse.png)

- **Fact Table:** `job_postings_fact`- Central Table consisting of job posting details such as job titles, avg yearly salary, job country etc.
- **Dimension Tables:**
  - `company_dim`- Contains company information linked to job postings
  - `skills_dim`- Contains name of skills as well as skill type required for a job posting
- **Bridge Table:** `skills_job_dim` Resolves the many-to-many relationship betweenjob postings and skills

By querying across these interconnected table, I extracted insights about skill demand, salary patterns and optimal skill combinations for data engineering roles.

## Tech Stack

- 🐤 **Query Engine:** DuckDB for fast OLAP style analytical queries
- 🧮 **Language:** SQL
- 📊 **Data Model:** Star schema with fact, dimension & bridge tables
- 🛠️ **Development:** VSCode for SQL editing & Terminal for DuckDB CLI
- 📦 **Version Control:** Git/Github for versioned SQL scripts

## Analysis Overview

### Query Structure

1. **[Top Demanded Skills](./01_top_demanded_skills.sql)**- Identifies the top 10 most in-demand skills required for remote Data Engineer jobs in India
2. **[Top Paying Skills](./02_top_paying_skills.sql)**- Analyses 25 of the highest paying skills with salary and demand metrics
3. **[Optimal Skills](./03_optimal_skills.sql)**- Calculates an optimal score using natural log of demand combined with median salary to identify the most valuable skills to learn

### Key Insights

- 🧠 **Core Languages:** SQL and Python each appear in ~2,500 job postings in India, these are the most demanded skills for a Data Engineer
- ☁️ **Cloud Platforms:** AWS and Azure are the leading cloud platforms and are critical for modern Data Engineering roles
- ⚙️ **Infra & Tooling:** Terraform pays above the core-skill median, but infra tools appear in only a small share of India DE postings.
- 📊 **Big Data Tools:** Databricks and PySpark pay the most, while Spark is in high demand at a mid-range salary.

## SQL Skills Demonstrated

### Query Design & Optimization

- **Complex Joins**: Multi-table `INNER JOIN` operations across `job_postings_fact`, `skills_job_dim`, and `skills_dim`
- **Aggregations**: `COUNT()`, `MEDIAN()`, `ROUND()`, `LN()` for statistical analysis
- **Filtering**: Boolean logic with `WHERE` clauses and multiple conditions (`job_title_short`, `job_work_from_home`, `job_country = 'India'`, `salary_year_avg IS NOT NULL`)
- **Sorting & Limiting**: `ORDER BY` with `DESC` and `LIMIT` for top-N analysis

### Data Analysis Techniques

- **Grouping**: `GROUP BY` for categorical analysis by skill
- **Mathematical Functions**: `LN()` for natural logarithm transformation to normalize demand metrics
- **Calculated Metrics**: Derived optimal score combining log-transformed demand with median salary
- **HAVING Clause**: Filtering aggregated results (skills with >= 100 postings)
- **NULL Handling**: Proper filtering of incomplete records (`salary_year_avg IS NOT NULL`)
