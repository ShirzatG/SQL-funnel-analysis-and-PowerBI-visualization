-- ============================================================
-- E-Commerce Funnel Analysis
-- analysis.sql — Analytical queries
-- Run schema.sql first to create the required views and tables
-- ============================================================


-- ------------------------------------------------------------
-- 1. CORE FUNNEL METRICS
-- Overall conversion rate at each stage
-- ------------------------------------------------------------

SELECT
    COUNT(*)                                                    AS total_users,
    ROUND(SUM(search)       * 1.0 / SUM(home),        2)       AS home_to_search,
    ROUND(SUM(payment)      * 1.0 / SUM(search),      2)       AS search_to_payment,
    ROUND(SUM(confirmation) * 1.0 / SUM(payment),     2)       AS payment_to_confirmation,
    ROUND(SUM(confirmation) * 1.0 / SUM(home),        2)       AS overall_conversion
FROM funnel;


-- ------------------------------------------------------------
-- 2. SEGMENTATION
-- ------------------------------------------------------------

-- Conversion rate by device
SELECT
    device,
    AVG(confirmation) AS conversion_rate
FROM funnel
GROUP BY device;


-- Conversion rate by gender
SELECT
    sex,
    AVG(confirmation) AS conversion_rate
FROM funnel
GROUP BY sex;


-- Conversion rate by device and gender
SELECT
    device,
    sex,
    COUNT(*)          AS users,
    AVG(confirmation) AS conversion_rate
FROM funnel
GROUP BY device, sex;


-- ------------------------------------------------------------
-- 3. ABANDONMENT
-- ------------------------------------------------------------

-- Overall payment abandonment rate
SELECT
    SUM(payment)                                                    AS reached_payment,
    SUM(confirmation)                                               AS completed,
    (SUM(payment) - SUM(confirmation)) * 1.0 / SUM(payment)        AS abandonment_rate
FROM funnel;


-- Payment abandonment rate by device
SELECT
    device,
    (SUM(payment) - SUM(confirmation)) * 1.0 / SUM(payment)        AS abandonment_rate
FROM funnel
GROUP BY device;


-- ------------------------------------------------------------
-- 4. TIME-BASED TRENDS
-- ------------------------------------------------------------

-- Weekly user acquisition
SELECT
    DATE_TRUNC('week', date)    AS week,
    COUNT(*)                    AS users
FROM funnel
GROUP BY week
ORDER BY week;


-- Day of week signup and conversion
SELECT
    TO_CHAR(date, 'day')        AS day_of_week,
    COUNT(*)                    AS users,
    AVG(confirmation)           AS conversion_rate
FROM funnel
GROUP BY day_of_week
ORDER BY users DESC;


-- ------------------------------------------------------------
-- 5. COHORT ANALYSIS
-- ------------------------------------------------------------

-- Cohort by signup date (daily)
SELECT
    date,
    COUNT(*)                    AS users,
    AVG(confirmation)           AS conversion_rate
FROM funnel
GROUP BY date
ORDER BY date;


-- Cohort by signup month
SELECT
    DATE_TRUNC('month', date)   AS cohort_month,
    COUNT(*)                    AS users,
    AVG(confirmation)           AS conversion_rate
FROM funnel
GROUP BY cohort_month
ORDER BY cohort_month;
