# Medicare Provider Cost & Utilization Analytics

An end-to-end healthcare data analytics project analyzing hospital financial performance, operating costs, Medicare payer mix, and Medicare-specific operating profitability across U.S. hospitals using Python, SQL, and Power BI.

## Project Overview

This project analyzes publicly available hospital financial and operational data from the **National Academy for State Health Policy (NASHP)**.

The analysis explores differences in hospital revenue, operating expenses, profitability, Medicare payer mix, and Medicare-specific operating performance across hospital types and U.S. states.

The objective is to transform raw hospital data into meaningful insights through data cleaning, exploratory data analysis, SQL-based business analysis, and interactive Power BI dashboards.

## Objectives

- Analyze hospital revenue, operating expenses, and net income.
- Compare financial performance across hospital types.
- Examine Medicare payer mix and Medicare operating profitability.
- Identify states with higher and lower average hospital profit margins.
- Identify loss-making hospitals and unusual financial performance.
- Build interactive dashboards to communicate healthcare financial insights.

## Tech Stack

- **Programming:** Python
- **Libraries:** Pandas, NumPy, Matplotlib, Seaborn
- **Database:** MySQL, SQL
- **Visualization:** Power BI, DAX
- **Analysis:** Exploratory Data Analysis, Descriptive Statistics, Data Cleaning, Financial Analysis

## Dataset

**Source:** National Academy for State Health Policy (NASHP)

**Dataset:** NASHP 2024 Hospital Cost Tool – 2025 December Data Release

**Original File:** `NASHP 2024 HCT Data 2025 Dec.xlsx`

The dataset contains hospital-level financial and operational information, including:

- Hospital revenue and operating expenses
- Net income and profit margins
- Medicare payer mix
- Medicare-specific operating profit/loss and margins
- Inpatient occupancy and adjusted patient discharges
- Hospital charges and operating costs
- Hospital ownership, facility type, and health system information

**Data Note:** This project uses NASHP hospital-level financial and operational data. It is not a CMS Medicare claims dataset. Medicare-related metrics are analyzed as reported in the source data.

## Project Workflow

1. **Data Collection:** Obtained and explored the publicly available NASHP hospital dataset.
2. **Data Cleaning:** Handled missing values, inconsistent formatting, column names, and data types using Python.
3. **Data Preparation:** Created cleaned and SQL-ready datasets for analysis.
4. **Exploratory Data Analysis:** Examined hospital profitability, financial performance, Medicare payer mix, occupancy, and cost-to-charge ratios.
5. **SQL Analysis:** Performed business-focused queries to compare hospital performance across states and facility types.
6. **Dashboard Development:** Created interactive Power BI dashboards using DAX measures and visualizations.

## Key Analytical Insights

- Analyzed **4,468 hospitals** across the United States.
- Short Term hospitals had higher average revenue and operating expenses than Critical Access hospitals.
- Critical Access hospitals had a higher average Medicare payer mix.
- Average Medicare operating margins differed between Critical Access and Short Term hospitals.
- State-level profitability varied considerably, with some states showing negative average hospital profit margins.
- Identified hospitals with significant financial losses for further investigation.

*Note: These are descriptive findings from the 2024 dataset and do not establish the causes of financial performance differences.*

## Power BI Dashboard

The Power BI report contains three analytical pages.

### 1. Hospital Overview
- Total hospitals
- Average revenue
- Average operating expenses
- Average profit margin
- Hospital distribution by facility type
- Average revenue vs. operating expenses
- Top 10 states by hospital count

### 2. Financial Performance Analysis
- Profitable and loss-making hospitals
- Average net income and profit margin
- Hospital profitability distribution
- Top 10 states by average profit margin
- Top 10 hospitals by net loss
- Profit margin comparison by hospital type

### 3. Medicare Analysis
- Average Medicare payer mix
- Average Medicare operating margin
- Medicare operating profit/loss
- Top 10 states by Medicare payer mix
- Medicare performance comparison by hospital type

### Dashboard Preview

Add your exported dashboard screenshots here:

**Hospital Overview**

![Hospital Overview](dashboard/screenshots/hospital_overview.png)

**Financial Performance**

![Financial Performance](dashboard/screenshots/financial_performance.png)

**Medicare Analysis**

![Medicare Analysis](dashboard/screenshots/medicare_analysis.png)

**Power BI Report:** `dashboard/medicare_dashboard.pbix`

## Repository Structure

```text
Medicare-Provider-Cost-Utilization-Analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│       ├── hospital_cleaned.csv
│       └── hospital_sql_ready.csv
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   └── 02_exploratory_data_analysis.ipynb
│
├── sql/
│   └── hospital_analysis.sql
│
├── dashboard/
│   ├── medicare_dashboard.pbix
│   ├── medicare_dashboard.pdf
│   └── screenshots/
│       ├── hospital_overview.png
│       ├── financial_performance.png
│       └── medicare_analysis.png
│
├── README.md
└── requirements.txt
```

## Skills Demonstrated

Python | SQL | MySQL | Power BI | DAX | Data Cleaning | EDA | Data Visualization | Financial Analysis | Business Intelligence

## Author

**Vidhi Mittal**

[GitHub](https://github.com/vidhim06) | [LinkedIn](https://www.linkedin.com/in/vidhi-mittal/)