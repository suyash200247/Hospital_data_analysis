# Hospital Data Analysis using SQL

#Project Overview

This project analyzes hospital operational data using **PostgreSQL**. It explores patient volumes, doctor availability, hospital departments, length of stay, and medical expenses through SQL queries.

The repository includes the dataset, table creation script, and 10 analysis queries so the work can be reviewed and reproduced.

## Dataset

- **File:** `data/hospital_data.csv`
- **Records:** 100
- **Fields:** 8
- **Fields included:** hospital name, location, department, doctors count, patients count, admission date, discharge date, and medical expenses.

The CSV is cleaned to retain the eight relevant columns and uses ISO-formatted dates (`YYYY-MM-DD`) for reliable PostgreSQL import.

## Tools and Technologies

- PostgreSQL
- SQL
- CSV

## Repository Structure

```text
hospital-data-analysis-sql/
├── data/
│   └── hospital_data.csv
├── sql/
│   └── hospital_analysis.sql
├── README.md
└── .gitignore
```

## How to Run

1. Install PostgreSQL and open a database using `psql` or pgAdmin.
2. Create or connect to a database for this project.
3. Run the `CREATE TABLE` statement in `sql/hospital_analysis.sql`.
4. From the repository root, load the CSV using the `\copy` command shown in the SQL file. In `psql`, uncomment and run that command, or use pgAdmin's Import/Export tool to import `data/hospital_data.csv` into the `hospital` table with **Header** enabled.
5. Run the analysis queries in `sql/hospital_analysis.sql`.

> Note: The `\copy` command is a `psql` client command, not standard SQL. If using pgAdmin's Query Tool, import the CSV through the table's Import/Export interface instead.

## Business Questions Answered

1. What is the total number of patients across all hospital records?
2. What is the average number of doctors recorded for each hospital?
3. Which three hospital-department records have the highest patient counts?
4. Which hospital record has the highest medical expenses?
5. What are the average medical expenses per stay-day for each hospital?
6. Which record has the longest stay duration?
7. How many patients are recorded for each location?
8. What is the average stay duration for each department?
9. Which department has the lowest total patient count?
10. What are the total medical expenses grouped by admission month?

## SQL Concepts Demonstrated

- `CREATE TABLE` and data types
- `SELECT`, `ORDER BY`, and `LIMIT`
- Aggregate functions: `SUM()`, `AVG()`
- Grouping with `GROUP BY`
- Date arithmetic and `DATE_TRUNC()`
- Handling division by zero with `NULLIF()`

## Notes and Assumptions

- The dataset contains hospital/department-level records and does not include individual patient identifiers. Therefore, the longest-stay query identifies the record with the longest admission-to-discharge interval; it cannot identify a named individual patient.
- Patient counts are summed across the supplied records. Interpret the result as the sum of the dataset's `patients_count` values, not necessarily unique patients.
- The expenses-per-day calculation excludes zero-day stays to avoid division by zero.
- The queries use PostgreSQL syntax.
