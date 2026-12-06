# Project 2 — SQL Retail Analytics & Business Intelligence

A completed SQLite portfolio project using a synthetic retail dataset for January–December 2025.

## Contents

- **SQL Scripts/** — 45 SQL files numbered 01–40. The view stages include separate create and test scripts.
- **Data/** — source workbook, four CSV exports, and the SQLite database.
- **Screenshots/** — seven selected evidence screenshots.
- **Reports/** — the edited project report, preserved with its original filename and contents.

The complete source package is provided as a ZIP archive in the repository root: `Project_2_SQL_Retail_Analytics.zip`.

## Database

The database contains four staging tables and four final relational tables. The final tables contain 1,338 records: 1,200 sales, 80 customers, 10 products, and 48 monthly regional targets. Five reusable SQL views were created and tested.

## Headline results

- Revenue: 997,532.50
- Profit: 298,715.00
- Profit margin: 29.95%
- Rift Valley: 145.87% annual target achievement
- Small Business: highest-revenue customer segment
- Electronics: highest-revenue product category
- Laptop: highest-revenue individual product

All amounts are presented without a currency symbol because the source workbook does not specify a currency code. The dataset is synthetic and intended for portfolio demonstration.

## Review

Start with scripts 01–15 for import, validation, schema creation, data loading, and record-count verification. Scripts 16–33 contain business analysis. Scripts 34–38 create and test reusable views. Scripts 39–40 verify foreign keys and views.
