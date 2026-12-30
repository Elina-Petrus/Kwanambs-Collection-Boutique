KWANAMBS COLLECTION BOUTIQUE
Project 1000 Tier 3 | CAP-03 Small Business Performance
Elina Petrus
24 December 2026

OVERVIEW
This solution integrates a fictional clothing boutique's CSV sales
register and JSON operations data in SQLite, checks the records,
processes new sales batches, incorporates verified expense receipts and
reports financial and stock indicators in Excel. All data are synthetic.

TOOLS AND SETUP
- SQLite 3.55.0 was used to execute and verify the SQL scripts.
- DB Browser for SQLite is the recommended desktop interface. Use a
  version containing SQLite JSON functions and window functions.
  Run SELECT sqlite_version(); and SELECT json_valid('{}'); to confirm.
- Microsoft Excel or a compatible spreadsheet application supporting
  SUM, SUMIFS, COUNTIFS and editable charts is needed for reporting.
  Workbook formulas and chart references have been verified through
  recalculation and rendering; native Excel desktop use is pending.
- diagrams.net (draw.io) is optional for editing the diagrams.
  The PDF versions can be viewed without it.
- A PDF reader and Word or another DOCX viewer can open the documents.
- No Python, API access, cloud account or paid reporting software is
  required to run the database solution. The AI evidence is supplied.

OPENING THE WORKING SOLUTION
1. Extract the entire ZIP into one folder. Preserve the folder structure.
2. Open 02_Database/Kwanambs_Collection.db in DB Browser for SQLite.
3. In Execute SQL, run PRAGMA foreign_keys = ON; and verify with
   PRAGMA foreign_keys; (expected 1). Enable it for each new connection
   before starting a transaction. Run PRAGMA integrity_check; (ok) and
   PRAGMA foreign_key_check; (no rows).
4. Open 05_BI_Reporting/Kwanambs_Performance_Dashboard.xlsx.
   The main database has 995 accepted business records: 706 sales,
   6 suppliers, 30 products, 179 stock receipts and 74 expenses.
   The 1,000 original raw records remain in staging. Three approved
   July expenses are additional to the original 992 accepted records.
5. Run each query in 03_Data_Processing/Advanced_SQL_Analysis.sql
   separately to view the analysis. Original analytical exports are the
   January to June baseline; the new queries may include July expenses.
6. Use 05_BI_Reporting/BI_Reporting_Queries.sql for the dashboard.
   The main report covers January to July 2026, with July partial.
   Expected figures: N$398,000 revenue, N$74,770 operating profit,
   N$45,320 outstanding and 706 sales.

REBUILDING THE INITIAL DATABASE
Use a new, empty database. Do not run these steps on the supplied main
database. Save changes between stages; scripts that start their own
transaction need no pending transaction in DB Browser.
1. Run 02_Database/Database_Schema.sql.
2. Run 03_Data_Processing/Raw_Staging.sql.
3. Import 01_Data/Retail_Sales.csv as sales_import using File > Import >
   Table from CSV file. Use headers and text fields, preserve spaces.
   Run Load_Sales.sql and Load_Operations.sql in 03_Data_Processing.
   The latter uses the embedded original JSON and SQLite JSON functions.
   Run DROP TABLE sales_import; after checking the staging counts.
   See Import_Instructions.txt for the complete steps.
4. Run Data_Profiling.sql one statement at a time. Confirm 1,000 raw
   records across the five staging tables. Original counts are 711
   sales, 6 suppliers, 30 products, 180 stock receipts, 73 expenses.
5. Run Data_Standardisation.sql, then Data_Migration.sql as a whole
   when there are no unsaved DB Browser edits. Run Data_Reconciliation.sql
   individually. Expected initial result: 992 accepted, 2 duplicates
   and 6 invalid exclusions. Initial expenses: 71; original sales: 706.
6. Read the verified receipt evidence in
   03_Data_Processing/AI_Processing. Run AI_Integration.sql once on
   the rebuilt database only after confirming the expense IDs and
   receipt references are unused. If the script errors before COMMIT,
   stop and roll back. Run AI_Reconciliation.sql and check against
   04_Quality_Assurance/AI_Integration_Reconciliation.csv.
   The resulting database has 74 expenses and 995 business records.
7. Run 02_Database/Reporting_Index.sql and verify the integrity checks.
8. Run Batch_Setup.sql from 03_Data_Processing/Automation to prepare
   the reusable batch tables and view. The working main database
   already includes these structures and the verified receipts.

REPRODUCING THE ACCEPTANCE TEST
1. Make a separate copy of the main database, not the completed test
   database. Keep the main database and reporting workbook unchanged.
2. In 03_Data_Processing/Automation run Batch_Setup.sql, then
   Load_Test_Batch.sql (12 records). Save pending changes.
3. Run Automation_Workflow.sql as a complete script and execute each
   Batch_Reconciliation.sql statement separately.
4. Expected first run: 12 input, 5 accepted, 2 duplicate, 5 rejected,
   0 unaccounted, 711 sales.
5. Without reloading the staging table, repeat Automation_Workflow.sql.
   Expected repeat: 12 input, 0 accepted, 7 duplicate, 5 rejected,
   0 unaccounted, 711 sales.
6. Run 04_Quality_Assurance/Acceptance_Checks.sql individually.
   Acceptance_Test_Results.csv records test status and evidence.
   Follow Acceptance_Test_Instructions.txt to reproduce the reporting
   update. The test-copy figures are N$400,270 revenue, N$75,530 operating
   profit and N$46,205 outstanding.
7. For the next sales register and error handling instructions, see
   Automation_Instructions.txt. For constraint tests and index plans,
   see 04_Quality_Assurance/Quality_Test_Instructions.txt.

REFRESHING THE DASHBOARD
Run the two statements in BI_Reporting_Queries.sql individually on
the relevant database and export their results to CSV with headers.
Copy values only, excluding headers, from the monthly export into
Monthly Data!A5:G11 (7 rows) and the product export into
Product Data!A5:G34 (30 rows). Preserve the formula columns and revenue
order. Check the month values are text in YYYY-MM format. Save the
refreshed workbook and check the Dashboard sheet. Full steps and
reporting period limitations are in BI_Refresh_Instructions.txt.

PACKAGE CONTENTS
Project_Report.pdf: consolidated technical report.
01_Data: source CSV, JSON, generation method and new sales batch.
02_Database: database, schema, ERD, architecture and data dictionary.
03_Data_Processing: import, profiling, ETL, advanced SQL, automation
and AI evidence.
04_Quality_Assurance: reconciliation, validation, optimisation, audit
records, acceptance tests, completed test copies, BI refresh evidence,
Final_Verification_Results.csv and Rubric_Checklist.txt.
05_BI_Reporting: dashboard, SQL reporting queries, KPI definitions,
CSV exports, findings and refresh instructions.
06_Portfolio: employer-facing case study and dated development log.

IMPORTANT LIMITATIONS
The original source data are synthetic and the reports are not actual
business statistics. The prototype assumes one product per invoice,
constant product cost, cumulative recorded payments and no tax, returns
or discounts. Historical inventory discrepancy P002 is unresolved.
The manual GUI reproduction on another computer remains pending.
Do not confuse the test-copy results with the live main database
snapshot. No live database connection is used in the dashboard.
