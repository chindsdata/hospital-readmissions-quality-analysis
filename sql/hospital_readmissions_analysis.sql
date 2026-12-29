
-- ============================================================
-- PROJECT: U.S. Hospital Readmissions & Quality Performance
-- SOURCE: CMS Hospital Readmissions Reduction Program
-- PERIOD: July 2021 - June 2024
-- TOOLS: Google BigQuery SQL
-- ============================================================

-- 1. TOTAL RECORDS AND UNIQUE HOSPITALS

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Facility ID`) AS unique_hospitals
FROM `healthcare-sql-practice-517420.hospital_data.hospital_readmissions`;


-- 2. RECORDS AND UNIQUE HOSPITALS BY CONDITION

SELECT
    `Measure Name`,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Facility ID`) AS unique_hospitals
FROM `healthcare-sql-practice-517420.hospital_data.hospital_readmissions`
GROUP BY `Measure Name`
ORDER BY total_records DESC;


-- 3. AVERAGE EXCESS READMISSION RATIO BY CONDITION

SELECT
    `Measure Name`,
    ROUND(AVG(`Excess Readmission Ratio`), 4) AS average_readmission_ratio
FROM `healthcare-sql-practice-517420.hospital_data.hospital_readmissions`
GROUP BY `Measure Name`
ORDER BY average_readmission_ratio DESC;


-- 4. PERFORMANCE DISTRIBUTION

SELECT
    CASE
        WHEN `Excess Readmission Ratio` > 1 THEN 'Above Expected'
        WHEN `Excess Readmission Ratio` < 1 THEN 'Below Expected'
        ELSE 'Equal to Expected'
    END AS performance_category,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2
    ) AS percentage
FROM `healthcare-sql-practice-517420.hospital_data.hospital_readmissions`
GROUP BY performance_category
ORDER BY total_records DESC;


-- 5. ABOVE-EXPECTED PERFORMANCE BY CONDITION

SELECT
    `Measure Name`,
    COUNT(*) AS total_records,
    COUNTIF(`Excess Readmission Ratio` > 1) AS above_expected_records,
    ROUND(
        COUNTIF(`Excess Readmission Ratio` > 1) * 100.0 / COUNT(*), 2
    ) AS above_expected_percentage
FROM `healthcare-sql-practice-517420.hospital_data.hospital_readmissions`
GROUP BY `Measure Name`
ORDER BY above_expected_percentage DESC;


-- 6. STATE-LEVEL READMISSION PERFORMANCE
-- Include states with at least 20 unique hospitals.

SELECT
    State,
    COUNT(DISTINCT `Facility ID`) AS unique_hospitals,
    COUNT(*) AS total_records,
    ROUND(AVG(`Excess Readmission Ratio`), 4) AS average_readmission_ratio,
    ROUND(
        COUNTIF(`Excess Readmission Ratio` > 1) * 100.0 / COUNT(*), 2
    ) AS above_expected_percentage
FROM `healthcare-sql-practice-517420.hospital_data.hospital_readmissions`
GROUP BY State
HAVING COUNT(DISTINCT `Facility ID`) >= 20
ORDER BY average_readmission_ratio DESC;


-- 7. STATE AND CONDITION COMPARISON
-- Include state-condition combinations with at least 10 hospitals.

SELECT
    State,
    `Measure Name`,
    COUNT(DISTINCT `Facility ID`) AS unique_hospitals,
    ROUND(AVG(`Excess Readmission Ratio`), 4) AS average_readmission_ratio
FROM `healthcare-sql-practice-517420.hospital_data.hospital_readmissions`
GROUP BY State, `Measure Name`
HAVING COUNT(DISTINCT `Facility ID`) >= 10
ORDER BY average_readmission_ratio DESC;
