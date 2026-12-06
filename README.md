# SQL Project 2

This repository contains the SQL Project 2 archive:

- `SQL-Project-2.zip`

## Project files

The project is currently packaged as a ZIP archive. Download and extract it to inspect the SQL scripts and any supporting project materials.

## Suggested review workflow

1. Extract the ZIP archive.
2. Identify the database engine and schema expected by the scripts.
3. Review the scripts before execution.
4. Run the work in a test database and verify the outputs.
5. Add a project summary, query explanations and screenshots after reviewing the archive contents.

## Repository note

The archive is present, but its detailed contents have not yet been catalogued in this repository. This README does not assume specific analyses or results.

---

## Separate portfolio project: SQL Retail Analytics & Business Intelligence

This is a separate, completed SQLite portfolio project using a synthetic retail dataset covering January–December 2025. The earlier `SQL-Project-2.zip` archive above is retained unchanged.

### Project scope

- Four imported source datasets: Sales, Products, Customers, and Targets.
- Four final relational tables: `sales`, `products`, `customers`, and `targets`, plus four retained staging tables.
- Data-quality checks for missing values, duplicates, business rules, dimensional integrity, and target records.
- 45 individual SQL files in `Project_2_SQL_Retail_Analytics/SQL Scripts/`, numbered 01–40, including separate create/test files for the reusable views.
- Five reusable SQL views for monthly, regional, customer-segment, product, and target performance.
- Seven selected screenshots documenting database structure, validation, and business results.

### Main findings

- 1,200 sales records, 80 customers, 10 products, and 48 monthly regional targets.
- Revenue: 997,532.50; profit: 298,715.00; profit margin: 29.95%.
- Rift Valley generated the highest regional revenue and achieved 145.87% of its annual target.
- Small Business was the highest-revenue customer segment.
- Electronics was the leading product category by revenue; Laptop was the leading product.
- The top three products contributed 71.97% of revenue.

The dataset is synthetic and intended for portfolio demonstration. Amounts are presented without a currency symbol because the source workbook does not specify a currency code.

### Project files

- `Project_2_SQL_Retail_Analytics/README.md` — project overview and review guidance.
- `Project_2_SQL_Retail_Analytics/SQL Scripts/` — all 45 individual SQL files.
- `Project_2_SQL_Retail_Analytics.zip` — complete package containing the database, source workbook, four CSV files, seven screenshots, and the edited Word report. This archive still needs to be uploaded to the repository.

The edited report is named `Project 2_SQL Retail Analytics Report.docx`; its filename and document contents are to remain unchanged.
