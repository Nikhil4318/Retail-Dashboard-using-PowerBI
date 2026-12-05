# 🛒 Retail Sales Dashboard using Snowflake & Power BI

An end-to-end data analytics project: a messy retail sales dataset is cleaned with SQL in **Snowflake** and visualised in an interactive **Power BI** dashboard.

## 📌 Project Overview
Real-world data is rarely clean. This project takes a raw retail sales file with inconsistent formats, duplicates and missing values, cleans it using SQL, and turns it into a dashboard for analysis.

## 🛠️ Tools Used
- **Snowflake**: data storage and SQL cleaning
- **SQL**: string functions, date conversion, window functions
- **Power BI Desktop**: data modelling and dashboard
- **Power Query**: loading and transforming data

## 🧹 Data Problems Found
The raw file (`raw_messy_retail_sale.csv`) has 2,496 rows and 20 columns with:
- 8 different date formats (including Excel serial numbers and impossible dates such as 31-02-2025)
- Header rows repeated inside the data
- Gender written as M, m, Male, male, F, f, Female...
- Mixed order and customer ID formats (`1408`, `ORD1298`, `ORD-1421`)
- Email typos, invalid phone numbers, missing customer names
- Duplicate customers and inconsistent store names

| Task | SQL used |
|---|---|
| Remove extra spaces | `TRIM` |
| Standardise IDs and store names | `RIGHT`, `CONCAT`, `UPPER`, `INITCAP` |
| Convert mixed dates to `yyyy-mm-dd` | `CASE`, `TRY_TO_DATE` |
| Fix email domain typos | `LEFT`, `LENGTH`, `CONCAT` |
| Fill invalid phone numbers | `CASE`, `LEN` |
| Rebuild missing customer names from email | `SUBSTR`, `POSITION`, `REPLACE` |
| Remove missing IDs and duplicates | `DELETE`, `DENSE_RANK() OVER (PARTITION BY ...)` |

## 📊 Power BI Dashboard
The dashboard (`dashboard/Retail_sales_dashboard.pbix`) connects to the cleaned data and includes:
- **Product-wise unit price**: bar chart
- **Product-wise discount**: column chart
- **Orders by order status** (Delivered, Shipped, Pending, Returned, Cancelled): line chart

## 📁 Repository Structure
```
├── data/
│   ├── raw/        raw_messy_retail_sale.csv
│   └── cleaned/    Cleaned_retail_sale.csv
├── sql/            snowflake_cleaning_queries.sql
├── dashboard/      Retail_sales_dashboard.pbix
├── images/         screenshots
└── README.md
```

## 👤 Author
**Nikhil**: [LinkedIn](https://www.linkedin.com/in/your-profile) · [GitHub](https://github.com/Nikhil4318)
