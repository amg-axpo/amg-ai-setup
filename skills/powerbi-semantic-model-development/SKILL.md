---
name: powerbi-semantic-model-development
description: >
  Advanced Power BI semantic model development standards, including DAX best practices,
  naming conventions, documentation rules, relationships quality, modeling patterns,
  performance tuning, metadata governance, and enterprise modeling discipline.
  Keywords: Power BI, semantic model, DAX, Tabular Editor, star schema, modeling, optimization.
---

# Power BI Semantic Model Development Skill

This skill provides authoritative guidance for designing, documenting, optimizing,
and governing enterprise‑grade Power BI semantic models.  
It consolidates industry best practices from SQLBI, Microsoft Learn, and leading
Power BI modeling standards.

---

## 1. Semantic Model Architecture

**Core principles**
- Use a **star schema** whenever possible (facts + dimensions).
- Avoid snowflake and highly normalized relational structures.
- Keep fact tables narrow, with numeric and key columns only.
- Dimensions should be descriptive and wide if needed.

**Do:**
- Build a **single source of truth** for metrics and business logic.
- Store **business logic in measures**, not calculated columns.
- Prefer import mode for performance unless DirectQuery is justified.

**Don’t:**
- Mix business domains in one model.
- Duplicate date tables or core dimensions.

---

## 2. Naming Conventions (SQLBI Standard)

### Golden Rules
- Names must be **clear for business users**.
- Avoid abbreviations unless commonly known (ROI, YOY).

### Tables
- No technical prefixes (`dim`, `fact`).
- Use **singular nouns** for descriptive entities:  
  `Customer`, `Product`, `Sales Region`
- Use plural/uncountable nouns for quantitative tables:  
  `Sales`, `Inventory`

### Columns
- No `string_`, `date_`, `int_` prefixes.
- Use readable names with spaces if visible:  
  `Order Date`, `Customer Name`

### Measures
- Use clear descriptive names:  
  `Sales Amount`, `Total Customers`
- Use time intelligence suffixes:  
  `Sales Amount YTD`, `Sales Amount PY`, `Revenue MOM`
- Avoid technical casing unless hidden.

### DAX Variables
- Use **PascalCase**:  
  `TotalCost`, `FilteredTable`
- Final variable should be:  
  `Result`

### User-Defined Functions
- Use **PascalCase**.
- Use category prefixes for model‑dependent functions:  
  `Local.GetCustomerDiscount`
- Use dot‑namespacing for libraries:  
  `Company.Math.SumTwoNumbers`
- Parameters must be in **camelCase**:  
  `salesTable`, `priceColumn`, `filterExpr`

---

## 3. Relationship Best Practices

**Required**
- Maintain a **clean star schema**: one-to-many from dimensions to facts.
- One active relationship per pair of tables.
- Avoid bi-directional filters unless absolutely needed.
- Date table must have:
  - Continuous date range
  - Marked as date table
  - Surrogate key

**Forbidden**
- Many-to-many relationships except when carefully designed.
- Ambiguous relationships.

---

## 4. DAG / DAX Coding Standards

### Structure
- Always use `VAR` blocks.
- Final expression must be a final variable:  
  `RETURN Result`
- No nested iterators inside filter arguments if avoidable.
- Avoid `FILTER` over large tables when measures can do it with context transition.

### Performance
- Avoid:
  - `CALCULATE` inside iterators unless needed
  - `FORMAT()` for numbers (slow; returns text)
  - Highly complex row-by-row logic
- Use:
  - `SUMX` only when base `SUM` cannot solve it
  - `DIVIDE()` instead of `/`
  - `KEEPFILTERS()` for safer filter application

### Common Patterns
- YTD, MTD, PY calculations follow SQLBI patterns.
- Avoid reinventing time intelligence.

---

## 5. Measure Management

**Best practice**
- Create **dedicated measure tables** (empty tables):
  `_Sales Measures`, `_Finance Measures`
- Group measures by functional domain.
- Use **display folders**:
  - Time Intelligence
  - KPIs
  - Ratios
  - Budgeting

**Documentation required**
- Every measure must include:
  - Purpose
  - Business definition
  - Logic summary
  - Owner/domain
- Use DAX comments:
```DAX
  // Calculates total sales after discounts
