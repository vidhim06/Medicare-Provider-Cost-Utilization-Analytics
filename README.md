# Medicare Provider Cost & Utilization Analytics

An in-progress healthcare data analytics project focused on analyzing Medicare inpatient hospital charges, payments, and utilization patterns across healthcare providers and diagnosis groups using Python, SQL, and Power BI.

## Project Overview

This project uses publicly available Medicare data from the Centers for Medicare & Medicaid Services (CMS) to explore variations in hospital charges, Medicare payments, and inpatient utilization.

The objective is to transform raw healthcare data into meaningful insights through data cleaning, validation, exploratory data analysis, SQL-based analysis, and interactive dashboards.

## Objectives

- Analyze hospital-level healthcare charges and Medicare payments.
- Compare provider costs across states and diagnosis-related groups (DRGs).
- Examine inpatient utilization and discharge patterns.
- Identify unusual variations in hospital charges using statistical analysis.
- Develop interactive dashboards to communicate healthcare insights.

## Tech Stack

- **Programming:** Python
- **Libraries:** Pandas, NumPy, Matplotlib, Seaborn
- **Database:** MySQL, SQL
- **Visualization:** Power BI, DAX
- **Statistical Analysis:** Descriptive Statistics, IQR-based Outlier Detection

## Dataset

**Source:** Centers for Medicare & Medicaid Services (CMS)

[Medicare Inpatient Hospitals – By Provider and Service](https://data.cms.gov/provider-summary-by-type-of-service/medicare-inpatient-hospitals/medicare-inpatient-hospitals-by-provider-and-service)

The project will use one year of publicly available inpatient hospital data containing provider-level and diagnosis-group information.

## Project Workflow

1. **Data Collection:** Download and explore public CMS Medicare inpatient data.
2. **Data Cleaning:** Handle missing values, duplicates, inconsistent records, and data types using Python.
3. **Data Validation:** Perform data quality checks and validate key metrics.
4. **Exploratory Data Analysis:** Analyze hospital charges, payments, and utilization trends.
5. **SQL Analysis:** Perform aggregations and comparisons across hospitals, states, and diagnosis groups.
6. **Outlier Analysis:** Apply statistical methods such as IQR to flag unusually high charges.
7. **Dashboard Development:** Build interactive Power BI dashboards to present findings.

## Planned Dashboard Pages

### 1. Cost & Utilization Overview
- Total inpatient discharges
- Average covered charges
- Average Medicare payments
- State-wise cost comparison
- Diagnosis-group analysis
- Hospital-level comparisons

### 2. Cost Variation & Outlier Analysis
- Hospitals with unusually high charges
- Diagnosis-wise charge variations
- Provider-level comparisons
- Statistical outlier identification
- State-wise distribution of flagged cases

## Repository Structure

```text
Medicare-Provider-Cost-Utilization-Analytics/
│
├── data/
│   └── README.md
│
├── notebooks/
│   └── 
│
├── sql/
│   └── 
│
├── dashboard/
│   └── 
│
├── README.md
└── requirements.txt
```

## Current Status

**In Progress**

Dataset exploration, data preparation, SQL analysis, statistical analysis, and dashboard development are planned as part of this project.

## Expected Outcome

An end-to-end healthcare analytics solution demonstrating practical skills in Python, SQL, data quality validation, statistical analysis, and business intelligence reporting.

## Author

**Vidhi Mittal**

[GitHub](https://github.com/vidhim06)
