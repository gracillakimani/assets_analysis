# Unclaimed Assets Analysis | SQL & Excel

## Project Overview

This project explores unclaimed assets data to identify trends, understand the distribution of asset values, and examine how unclaimed assets are distributed across different counties and asset-holding institutions.

The analysis uses **MySQL for data querying, cleaning and joining tables**, followed by **Microsoft Excel for data analysis, PivotTables and dashboard-style reporting**.

The main objective is to uncover useful insights into asset ownership, asset status, financial value and geographical distribution.

## Tools & Technologies

- **MySQL:** Data exploration, cleaning, aggregation and joining tables.
- **Microsoft Excel:** Data analysis, PivotTables, PivotCharts and data visualization.

## Dataset Overview

The project uses four related datasets:

| Table | Description |
|---|---|
| Holders | Information about institutions holding assets |
| Owners | Information about asset owners |
| Assets | Asset records, values and status |
| Claims | Claims-related records |

The final Excel analysis dataset contains 80 asset records with information including:

- Asset ID
- Owner ID
- Holder ID
- Asset amount
- Date received
- Asset status
- Owner's name
- County
- Holder name and type
- Year

## SQL Analysis

MySQL was used to explore and prepare the data.

Key activities included:

1. Exploring the four database tables.
2. Identifying asset records by status.
3. Standardizing asset status using `LOWER()` and `TRIM()`.
4. Removing unnecessary whitespace from owner names.
5. Filtering unclaimed assets.
6. Calculating the total asset value and number of records by status.
7. Joining the Assets, Owners and Holders tables to create a more comprehensive dataset.
8. Analyzing the total value of unclaimed assets by county.

Example SQL query:

```sql
-- Unclaimed assets per county
SELECT o.county, SUM(amount) AS total
FROM assets a
JOIN owners o
    ON a.owner_id = o.owner_id
WHERE status = 'unclaimed'
GROUP BY county
ORDER BY total DESC;
```

## Excel Analysis

After preparing the data in SQL, I used Excel to perform further analysis.

The analysis included:

- Asset distribution by status.
- Total asset value by county.
- Asset value by holder type.
- Asset value across different years.
- Detailed examination of unclaimed assets.

PivotTables and PivotCharts were used to summarize the data and make comparisons easier.

## Key Findings

Based on the dataset:

| Metric | Result |
|---|---:|
| Total asset records | 80 |
| Total asset value | 4,926,900 |
| Unclaimed asset records | 51 |
| Unclaimed asset value | 3,120,500 |
| Claimed asset records | 12 |
| Paid asset records | 17 |

Additional observations:

- Unclaimed assets account for the largest number of records.
- Unclaimed assets represent the largest share of the total recorded asset value.
- Nairobi has the highest total asset value among the counties in the dataset.
- Banks account for the highest total asset value among the holder categories.

## Skills Demonstrated

Through this project, I demonstrated practical skills in:

- SQL querying and data manipulation.
- Data cleaning and standardization.
- SQL JOIN operations.
- Aggregate functions such as `SUM()` and `COUNT()`.
- GROUP BY and ORDER BY.
- Excel PivotTables and PivotCharts.
- Data summarization and visualization.
- Extracting insights from structured datasets.

## Project Files

- `asset.prac.sql` – SQL queries used for data exploration, cleaning and analysis.
- `Assets _analysis_d.xlsx` – Excel workbook containing the prepared dataset, PivotTables and analysis.

## Conclusion

This project demonstrates how SQL and Excel can work together to transform raw asset records into meaningful information.

The analysis provides insights into unclaimed asset values, ownership distribution, geographical patterns and the institutions holding the assets.

---

**Author:** [Grace Priscilla Kimani]

**Tools:** MySQL | Microsoft Excel

**Project Category:** Data Analytics
