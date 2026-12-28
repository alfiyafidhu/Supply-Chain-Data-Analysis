# Supply Chain & Commercial Analytics

**Tools:** Excel, Power Query, MySQL  
**Project type:** Business analytics training case study

## Objective

Evaluate sales drivers, profitability, customer segments, geographic performance, order status and shipping efficiency to guide commercial and operational decisions.

## Workflow

- Import and inspect the 180,519-record source dataset. Validate dates, missing values and duplicates as part of the SQL workflow.
- Transform the data in Excel/Power Query and create an analytical view, with a saved cleaned subset of 65,752 rows.
- Build PivotTables, charts, slicers and a dashboard that summarize commercial and delivery performance.
- Analyze observed patterns and develop recommendations for fulfillment, inventory and resource allocation.

## Saved dashboard results

The uploaded workbook contains Raw Data, Cleaned Dataset, EDA, Dashboard and Insights sheets. Its saved dashboard measures describe the cleaned subset, not the full source population.

| Metric | Saved workbook value |
| --- | ---: |
| Source records | 180,519 |
| Cleaned subset rows | 65,752 |
| Sales | 12,770,673.15 |
| Reported profit | 1,388,652.06 |
| Counted order ID entries | 65,752 |
| Order item quantity | 115,335 |
| Mean actual shipping days | 3.50 |
| Late delivery rate | 54.82% |

The monthly, customer-segment and shipping aggregates reconcile to saved dashboard sales. The order count is a count of Order ID entries, not independently verified distinct orders. The source currency is not asserted here.

## Insights and recommendations

- Consumer is the largest customer segment in the saved analysis: 34,119 counted entries and 6.76M recorded sales.
- Standard Class carries the largest saved shipment quantity (72,720 units); review capacity and delivery reliability.
- Late delivery is a major operational risk in the subset. Investigate delay patterns by mode and region before changing fulfillment policies.
- Sales peak in October within the saved month-of-year summary. Because the summary combines months across the source, confirm date coverage before attributing seasonality.

## Published artifacts

![Original saved PivotTable analysis preview](screenshots/pivot-analysis.png)

- [Saved dashboard KPIs](aggregate/kpis.csv)
- [Month-of-year sales and profit](aggregate/monthly.csv)
- [Customer segment totals](aggregate/segment.csv)
- [Shipping performance](aggregate/shipping.csv)
- [MySQL project scripts](sql/README.md)

The CSVs contain aggregate values extracted from the supplied final workbook. The source workbook and row-level data contain sensitive customer attributes and are intentionally not redistributed. Privacy-safe excerpts of the original MySQL scripts are included; the original import log confirms 180,519 records imported, with no deleted or skipped rows and no warnings. The scripts have not been rerun against the full source in MySQL here; full-dataset analytical reconciliation and dataset attribution remain pending. The existing preview labels a geographic pivot as countries when its rows are regions; the README uses the correct distinction.

[Professional profile](https://github.com/alfiyafidhu) · [Excel portfolio](https://github.com/alfiyafidhu/Excel-Data-Analytics)
