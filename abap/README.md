# Native ABAP companion examples

These standalone classic ABAP reports demonstrate selected FactoryIQ business rules using local data. They are not called by React and do not connect to SAP or post business documents. The Vercel app continues to execute its existing TypeScript engine.

| Report | Related TypeScript module | Example expected result |
|---|---|---|
| ZFACTORY_INVOICE_MATCH | threeWayMatch.ts | Defaults pass; change amount to 9000 for PP block, or quantity to 80 for DQ block |
| ZFACTORY_STOCK_MRP | mrp.ts | First demo material proposes 30 units; second proposes zero |
| ZFACTORY_PAYMENT_PROPOSAL | postingRules.ts | V001 selected, V002 blocked, V003 skipped; total 1500 |

These are simplified companion implementations, not full ports. Invoice example uses professional-style price tolerances and zero quantity tolerance; MRP uses a simplified reorder gap; payment example omits discounts, credit offsets and vendor grouping.

## Running
Create each report with its matching Z name in an ABAP 7.40+ classic development system (SE38 or ADT where executable reports are supported), paste the source, syntax-check, activate and execute. No custom DDIC tables are needed. An actual SAP runtime is required for validation; these files have not been compiled or executed here. They are not ABAP Cloud/RAP services.
