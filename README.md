[Superstore_Sales_and_Profit_Dashboard.pdf](https://github.com/user-attachments/files/36198629/Superstore_Sales_and_Profit_Dashboard.pdf)
# Superstore Sales Analysis: SQL and Dashboard

## Question
Where does this store make money, and where does it lose it?

## Data
Superstore dataset (Kaggle): https://www.kaggle.com/datasets/vivek468/superstore-dataset-final
9,994 orders, 21 columns (orders, customers, products, region, sales, discount, profit), 2014 to 2017. No missing values and no duplicates.

## Dashboard
Live dashboard: https://datastudio.google.com/reporting/d1ec9211-7d4c-4d0c-9256-c8c710842f44
 PDF version: [Dashboard PDF](Superstore_Sales_and_Profit_Dashboard.pdf)


## Method
- Loaded the data in Python (pandas) and converted dates to real dates
- Renamed columns to SQL-friendly names
- Saved the data into a SQLite database and answered business questions with SQL (GROUP BY, ORDER BY, CASE, HAVING, subquery)
- Built an interactive dashboard in Google Looker Studio
- Tools: Python, pandas, SQL (SQLite), Google Colab, Looker Studio

## Key findings
1. The store made about 2.30M in sales and 286K in profit (about 12.5% margin) across 9,994 orders
2. Technology (17.4%) and Office Supplies (17.0%) have strong margins, but Furniture earns only 2.5% on 742K in sales
3. 1,393 orders (14% of all) with discounts above 20% lost about 135K in total, and they lose money in every category
4. Furniture gives heavy discounts (above 20%) on 25.6% of its orders, against 11.3% for Office Supplies and 9.3% for Technology
5. Tables (-17.7K) and Bookcases (-3.5K) are loss-making and have the highest average discounts in Furniture (26.1% and 21.1%)
6. Discount does not explain everything: Binders have the highest average discount (37.2%) but still earn 30.2K, while Supplies lose money (-1.2K) at only 7.7% average discount
7. From 2014 to 2017, sales grew about 51% and profit about 89%

## Recommendation
Limit discounts above 20%, especially on Furniture. Review pricing on Tables, Bookcases and Supplies. Check why Binders stay profitable with high discounts.

## Limitations
- One fictional store, 2014 to 2017
- No cost, customer or competitor data
- The analysis shows association, not proof that discounts caused the losses
- Some customers may have bought only because of the discount

## Files
- superstore_eda.ipynb: cleaning and SQL analysis
- superstore_queries.sql: all SQL queries with comments
- dashboard.pdf: dashboard preview

## How to run
Download the CSV from Kaggle, open the notebook in Google Colab, upload the CSV and run the cells.
