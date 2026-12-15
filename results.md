# Sales Data Analytics - Project Results

## Database Environment
- PostgreSQL 17
- DB Fiddle
- Synthetic sales dataset

## Dataset Summary
- Customers: 8
- Products: 6
- Sales Transactions: 20
- Regions: 4
- Product Categories: 3
- Analysis Period: January-May 2026

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Revenue | $12,260 |
| Total Transactions | 20 |
| Average Transaction Value | $613 |
| Unique Customers | 8 |

## Monthly Revenue Analysis

| Month | Revenue | Growth |
|---|---:|---:|
| January | $2,775 | N/A |
| February | $2,030 | -26.85% |
| March | $3,150 | 55.17% |
| April | $2,380 | -24.44% |
| May | $1,925 | -19.12% |

## Key Business Insights

- March recorded the highest monthly revenue of $3,150.
- March achieved the highest monthly growth of 55.17%.
- John Smith was the highest-spending customer at $2,470.
- Revenue declined in April and May.
- Customers were classified into four spending segments using NTILE.

## Data Quality Results

- Missing sales values: 0
- Duplicate transaction IDs: 0
- Invalid sales quantities: 0
- Invalid product prices: 0

## Advanced SQL Techniques

- Common Table Expressions (CTEs)
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- LEAD()
- NTILE()
- Cumulative revenue
- Subqueries
- Month-over-month growth analysis

## Live SQL Demonstration

[View PostgreSQL execution](https://dbfiddle.uk/NBjWrzef)

## Conclusion

This practice project demonstrates relational database design,
data validation, SQL analytics, customer segmentation,
revenue reporting and advanced window functions.

All records are synthetic and used for educational purposes.
