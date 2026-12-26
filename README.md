# Supply Chain & Commercial Analytics

**Tools:** Microsoft Excel, Power Query, MySQL

## Objective

Evaluate commercial performance and shipping efficiency using a supply chain dataset containing 180,519 records. The analysis examines sales, profitability, customer segments, geographic markets and late-delivery risk.

## Analytical workflow

1. Import and validate the source data; check for missing or duplicate records and convert date fields.
2. Use SQL to summarise sales, order-item quantities and profit, and compare products, categories, segments and regions.
3. Analyse shipping modes, delivery status and late-delivery risk.
4. Build an interactive Excel dashboard with PivotTables, charts and slicers to explore performance.

## Business questions

- Which markets, product categories and customer segments drive sales and profit?
- How does sales performance change over time?
- Which shipping methods and regions warrant closer investigation for delivery delays?
- Where could fulfilment and commercial decisions be improved?

## Working analysis preview

![Original Excel PivotTable summary of sales, customer segments, payment type, order status and shipping performance](screenshots/pivot-analysis.png)

This is a saved working view, not the final interactive dashboard. It shows 65,752 counted order-ID entries in the displayed pivots, rather than the complete 180,519-record source import. The figures should not be treated as full-dataset totals or distinct order counts. The geographic table is labelled as countries but displays regions; this needs correction in the final workbook.

## Data and privacy

The source schema includes customer identifiers and contact-related fields among its transactional attributes. The raw dataset is intentionally not included. Any future published data extract should exclude identifying and credential-related fields and respect the dataset's sharing terms.

## Portfolio status

Project scope and methodology are documented here. The original working PivotTable screenshot is included. The final Excel dashboard, SQL scripts, further anonymised outputs and dataset-source attribution have not yet been added to this repository. Numerical results should be checked against the original queries and workbook before publication.

[Back to my GitHub profile](https://github.com/alfiyafidhu)
