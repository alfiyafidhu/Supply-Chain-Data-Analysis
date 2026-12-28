# MySQL analysis scripts

The supplied SQL project scripts have been prepared for public sharing as three privacy-safe excerpts. They preserve the author's preparation and aggregate-analysis logic without personally identifying fields, raw row previews, or customer-level outputs.

## Order of execution

1. Import an authorized, sanitized dataset into `project1.rawdata` using MySQL Workbench or a local MySQL client. Keep only the business columns referenced in the preparation script; the source is not included.
2. [Data preparation](01-data-preparation.sql): source-row and unique order-item checks, type conversion, date parsing and creation of the minimized `cleaned_data` table.
3. [Business analysis](02-business-analysis.sql): revenue and profitability, time trends, product/category performance, segment and market analysis, delivery risk, a product dimension and left join, and aggregate CASE-based classification.
4. [Business questions](03-business-questions.sql): aggregate query excerpts from the original Q&A file, including sales, profit, market, product, region and shipping performance.

Use a fresh schema or review already-existing tables before creating tables. Verify the source date format with your own authorized extract. The example scripts were reviewed and checked against a small mock schema; they have not been run against the source in MySQL here.

## Verified original import

The author's original command-prompt log shows a successful import of 180,519 records with no skipped or deleted rows and no warnings. That log contains local computer information and is not published. The saved Excel dashboard is a separate 65,752-row cleaned subset, so its saved aggregates should not be presented as full-source SQL results.

## Reporting grain

`COUNT(*)` counts order-item records; `COUNT(DISTINCT order_id)` counts distinct orders. The late-delivery risk rate is expressed as a percentage of order-item records. Reported profit is summed at the source row grain; validate its business definition before interpretation.

[Back to the supply-chain case study](../README.md)
