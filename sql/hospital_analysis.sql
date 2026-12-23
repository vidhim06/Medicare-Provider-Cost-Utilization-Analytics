-- ==========================================
-- Medicare Provider Cost & Utilization Analytics
-- SQL Business Analysis
-- ==========================================

USE medicare_analytics;

-- Query 1: Overall Hospital Financial Performance

SELECT
    COUNT(*) AS total_hospitals,
    ROUND(AVG(net_patient_revenue), 2) AS avg_revenue,
    ROUND(AVG(operating_expenses), 2) AS avg_operating_expenses,
    ROUND(AVG(net_income_loss), 2) AS avg_net_income,
    ROUND(AVG(net_profit_margin) * 100, 2) AS avg_profit_margin_pct
FROM hospital_sql_ready;

/*
Business Insights:
- Dataset contains 4,468 hospitals.
- Average net patient revenue: $303.35 million.
- Average operating expenses: $310.94 million.
- Average net income: $27.40 million.
- Average net profit margin: 5.38%.

Conclusion:
The dataset shows a positive average net profit margin
of 5.38%, although financial performance varies across hospitals.
*/

-- Query 2 – Financial Performance by Facility Type

SELECT
    facility_type,
    COUNT(*) AS total_hospitals,
    ROUND(AVG(net_patient_revenue) / 1000000, 2) AS avg_revenue_millions,
    ROUND(AVG(operating_expenses) / 1000000, 2) AS avg_expenses_millions,
    ROUND(AVG(net_income_loss) / 1000000, 2) AS avg_net_income_millions,
    ROUND(AVG(net_profit_margin) * 100, 2) AS avg_profit_margin_pct
FROM hospital_sql_ready
GROUP BY facility_type
ORDER BY avg_profit_margin_pct DESC;

/*
Business Insights:
- Critical Access Hospitals: 1,370.
- Short Term Hospitals: 3,098.
- Average profit margin:
  Critical Access: 5.90%.
  Short Term: 5.15%.
- Short Term hospitals have substantially higher
  average revenue and net income.
- Critical Access Hospitals show a slightly higher
  average profit margin despite their smaller scale.

Conclusion:
Hospital size and revenue scale do not necessarily
translate into a higher profit margin.
*/

--Query 3 – Most Profitable States

SELECT
    state,
    COUNT(*) AS total_hospitals,
    ROUND(AVG(net_income_loss) / 1000000, 2) AS avg_net_income_millions,
    ROUND(AVG(net_profit_margin) * 100, 2) AS avg_profit_margin_pct
FROM hospital_sql_ready
GROUP BY state
HAVING COUNT(*) >= 10
ORDER BY avg_profit_margin_pct DESC
LIMIT 10;

-- Business Insights:
-- 1. Florida ranks first with an average profit margin of 16.38%.
-- 2. Kentucky and Utah follow with 15.00% and 13.26%.
-- 3. All top 10 states have average profit margins above 9.8%.
-- 4. Results are based on averages, not median margins.
-- 5. State-level profitability does not necessarily indicate operational efficiency.

-- Query 4: Least Profitable States

SELECT
    state,
    COUNT(*) AS total_hospitals,
    ROUND(AVG(net_income_loss) / 1000000, 2) AS avg_net_income_millions,
    ROUND(AVG(net_profit_margin) * 100, 2) AS avg_profit_margin_pct
FROM hospital_sql_ready
GROUP BY state
HAVING COUNT(*) >= 10
ORDER BY avg_profit_margin_pct ASC
LIMIT 10;

-- Business Insights:
-- 1. Alabama has the lowest average profit margin at -2.98%.
-- 2. Connecticut and Arkansas follow at -2.79% and -2.38%.
-- 3. Four states have negative average profit margins.
-- 4. Wyoming, Tennessee, West Virginia and Rhode Island have low but positive margins.
-- 5. State averages do not mean every hospital has the same profitability status.

-- Query 5: Medicare Payer Mix by State

SELECT
    state,
    COUNT(*) AS total_hospitals,
    ROUND(AVG(medicare_payer_mix) * 100, 2) AS avg_medicare_payer_mix_pct
FROM hospital_sql_ready
GROUP BY state
HAVING COUNT(*) >= 10
ORDER BY avg_medicare_payer_mix_pct DESC
LIMIT 10;

-- Business Insights:
-- 1. South Dakota has the highest average Medicare payer mix at 37.93%.
-- 2. Kansas (37.26%) and Nebraska (37.08%) rank second and third.
-- 3. The top 10 states have Medicare payer mixes ranging from 28.45% to 37.93%.
-- 4. Higher Medicare payer mix indicates greater reliance on Medicare-related revenue.
-- 5. These findings can help identify states where hospitals have greater Medicare exposure.

-- Query 6 – Medicare Operating Profitability by Facility Type

SELECT
    facility_type,
    COUNT(*) AS total_hospitals,
    ROUND(AVG(medicare_operating_profit_margin) * 100, 2)
        AS avg_medicare_profit_margin_pct,
    ROUND(AVG(medicare_hospital_operating_profit_loss) / 1000000, 2)
        AS avg_medicare_operating_profit_millions
FROM hospital_sql_ready
GROUP BY facility_type;

-- Business Insights:
-- 1. Short Term Hospitals have an average Medicare operating margin of -7.13%.
-- 2. Critical Access Hospitals have a positive average Medicare operating margin of 0.42%.
-- 3. Average Medicare operating loss is $4.16 million for Short Term Hospitals.
-- 4. Critical Access Hospitals report a small average Medicare operating profit of $0.07 million.
-- 5. Medicare-specific profitability differs significantly between facility types.

-- Query 7 – Average Cost-to-Charge Ratio by Facility Type
SELECT
    facility_type,
    COUNT(*) AS total_hospitals,
    ROUND(AVG(cost_to_charge_ratio) * 100, 2) AS avg_cost_to_charge_pct
FROM hospital_sql_ready
GROUP BY facility_type
ORDER BY avg_cost_to_charge_pct DESC;

-- -- Business Insights:
-- 1. Critical Access Hospitals have an average cost-to-charge ratio of 58.14%.
-- 2. Short Term Hospitals have an average ratio of 24.92%.
-- 3. The difference highlights variations in hospital cost structures and charging practices.
-- 4. A lower cost-to-charge ratio does not automatically indicate better financial performance.

-- Query 8: Top 10 hospitals by net profit margin.

SELECT
    hospital_name,
    state,
    facility_type,
    ROUND(net_profit_margin * 100, 2) AS profit_margin_pct,
    ROUND(net_income_loss / 1000000, 2) AS net_income_millions
FROM hospital_sql_ready
WHERE net_profit_margin IS NOT NULL
ORDER BY net_profit_margin DESC
LIMIT 10;
-- Business Insights:
-- 1. UCI Health - Fountain Valley has the highest net profit margin at 385.67%.
-- 2. Rankin County Hospital District ranks second at 308.27%.
-- 3. Texas and Florida have multiple hospitals among the top 10.
-- 4. Both Critical Access and Short Term Hospitals appear in the top 10.
-- 5. Extremely high profit margins should be investigated before drawing conclusions.

--Query 9: Top 10 hospitals by Medicare operating profit margin.
SELECT
    hospital_name,
    state,
    facility_type,
    ROUND(medicare_operating_profit_margin * 100, 2)
        AS medicare_profit_margin_pct,
    ROUND(medicare_hospital_operating_profit_loss / 1000000, 2)
        AS medicare_profit_loss_millions
FROM hospital_sql_ready
WHERE medicare_operating_profit_margin IS NOT NULL
ORDER BY medicare_operating_profit_margin DESC
LIMIT 10;

-- Business Insights:
-- 1. Endless Mountains Health Systems and Jersey Shore Hospital have 100% Medicare operating margins.
-- 2. Bullock County Hospital ranks third at 97.91%.
-- 3. Most hospitals in the top 10 are Short Term Hospitals.
-- 4. All 10 hospitals report positive Medicare operating margins.
-- 5. Extremely high margins should be validated before drawing conclusions.

-- Query 10 – Hospitals with the Highest Operating Expenses
SELECT
    hospital_name,
    state,
    facility_type,
    ROUND(operating_expenses / 1000000, 2) AS operating_expenses_millions,
    ROUND(net_patient_revenue / 1000000, 2) AS revenue_millions
FROM hospital_sql_ready
WHERE operating_expenses IS NOT NULL
ORDER BY operating_expenses DESC
LIMIT 10;

-- Business Insights:
-- 1. New York Presbyterian Hospital has the highest operating expenses ($10.20 billion).
-- 2. Cleveland Clinic ranks second at $9.19 billion.
-- 3. New York has three hospitals among the top 10.
-- 4. All top 10 hospitals are Short Term Hospitals.
-- 5. Some hospitals have operating expenses exceeding net patient revenue.

-- Query 11 – Identify Loss-Making Hospitals
SELECT
    hospital_name,
    state,
    facility_type,
    ROUND(net_income_loss / 1000000, 2) AS net_loss_millions,
    ROUND(net_profit_margin * 100, 2) AS profit_margin_pct
FROM hospital_sql_ready
WHERE net_income_loss < 0
ORDER BY net_income_loss ASC
LIMIT 10;

-- Business Insights:
-- 1. Froedtert Memorial Lutheran Hospital reports the largest net loss ($1,014.34 million).
-- 2. Gundersen Lutheran Medical Center ranks second with a loss of $794.26 million.
-- 3. California and Pennsylvania have multiple hospitals among the top 10.
-- 4. All 10 loss-making hospitals in this ranking are Short Term Hospitals.
-- 5. These results highlight significant differences in hospital financial performance.