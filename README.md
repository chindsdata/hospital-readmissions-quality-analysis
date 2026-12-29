
# U.S. Hospital Readmissions & Quality Performance Analysis

## Project Overview

This project analyzes hospital readmission performance across the United States using data from the Centers for Medicare & Medicaid Services (CMS) Hospital Readmissions Reduction Program (HRRP).

The analysis focuses on three conditions:

- Chronic Obstructive Pulmonary Disease (COPD)
- Heart Failure
- Pneumonia

The objective was to explore differences in hospital readmission performance across conditions, states, and individual hospitals, and translate the findings into an interactive Power BI dashboard.

**Reporting Period:** July 2021 – June 2024

---

## Business Questions

1. What percentage of hospital-condition records have excess readmission ratios above the expected benchmark?
2. How does readmission performance differ across COPD, Heart Failure, and Pneumonia?
3. Which states have the highest average Excess Readmission Ratios?
4. How does hospital-condition performance vary across individual hospitals?
5. What patterns can be identified in hospital readmission performance?

---

## Dataset

**Source:** CMS Hospital Readmissions Reduction Program (HRRP)

The original dataset contained 18,330 records and 12 columns.

Three condition categories were selected, resulting in 9,165 records. After excluding records without an Excess Readmission Ratio, 7,659 records remained for the primary performance analysis.

Key fields included:

- Facility Name
- Facility ID
- State
- Measure Name
- Number of Discharges
- Excess Readmission Ratio
- Predicted Readmission Rate
- Expected Readmission Rate
- Number of Readmissions

---

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preparation |
| Pandas | Data manipulation and analysis |
| Google Colab | Python development |
| SQL | Data querying and analysis |
| Google BigQuery | Database querying |
| Power BI | Interactive dashboard development |
| DAX | Calculated columns and measures |
| GitHub | Project documentation and version control |

---

## Data Cleaning & Preparation

Data preparation was completed using Python and Pandas in Google Colab.

Steps included:

1. Imported the original CMS dataset.
2. Selected COPD, Heart Failure, and Pneumonia records.
3. Checked for duplicate records.
4. Reviewed missing values.
5. Converted date fields to datetime format.
6. Created a numeric readmission field while preserving original text values.
7. Retained missing values rather than replacing them with zero.
8. Created an analysis-ready dataset by excluding records without an Excess Readmission Ratio.
9. Exported the cleaned datasets for further analysis.

---

## SQL Analysis

Google BigQuery was used to analyze the prepared dataset.

Queries examined:

- Total records and unique hospitals
- Readmission performance by condition
- Above-expected performance percentages
- State-level readmission performance
- State-by-condition comparisons

---

## Key Findings

### 1. Overall Readmission Performance

- 7,659 hospital-condition records analyzed.
- 2,744 unique hospitals represented.
- Overall average Excess Readmission Ratio: **1.0014**.
- 47.66% of hospital-condition records were above expected.

### 2. Performance by Condition

Heart Failure had the highest percentage of records above expected at 48.91%, followed by COPD at 47.22% and Pneumonia at 46.81%.

### 3. Average Excess Readmission Ratios

| Condition | Average Ratio |
|---|---:|
| Pneumonia | 1.0015 |
| Heart Failure | 1.0014 |
| COPD | 1.0011 |

Average ratios were relatively similar across all three conditions.

### 4. Geographic Performance

Massachusetts had the highest state-level average Excess Readmission Ratio in the analysis at 1.0393, followed by New Jersey at 1.0293 and West Virginia at 1.0200.

---

## Power BI Dashboard

The interactive Power BI report contains four pages:

1. **Executive Overview:** Overall performance metrics and key findings.
2. **Geographic Analysis:** State-level readmission performance comparisons.
3. **Condition Analysis:** Comparison of COPD, Heart Failure, and Pneumonia.
4. **Hospital Performance:** Hospital-condition-level comparisons and performance details.

### Dashboard Screenshots

#### Executive Overview
![Executive Overview](dashboard/screenshots/executive_overview.png)

#### Geographic Analysis
![Geographic Analysis](dashboard/screenshots/geographic_analysis.png)

#### Condition Analysis
![Condition Analysis](dashboard/screenshots/condition_analysis.png)

#### Hospital Performance
![Hospital Performance](dashboard/screenshots/hospital_performance.png)

---

## Limitations

- The analysis uses hospital-condition-level reporting rather than individual patient-level data.
- Records without an Excess Readmission Ratio were excluded from the primary performance analysis.
- Hospitals may contribute multiple records across the three conditions.
- Smaller discharge counts may produce less stable estimates.
- Findings are descriptive and do not establish causation or definitive hospital quality rankings.

---

## Conclusion

This project demonstrates how healthcare quality data can be cleaned, queried, analyzed, and transformed into interactive visualizations.

The analysis identified differences in readmission performance across conditions, states, and hospitals, demonstrating how data analytics can support healthcare quality reporting and identify areas for further investigation.

---

## Skills Demonstrated

Python | Pandas | SQL | Google BigQuery | Power BI | DAX | Data Cleaning | Data Analysis | Data Visualization | Healthcare Analytics

## Data Source

[Centers for Medicare & Medicaid Services — Hospital Readmissions Reduction Program](https://www.cms.gov/medicare/quality/value-based-programs/hospital-readmissions-reduction-program)
