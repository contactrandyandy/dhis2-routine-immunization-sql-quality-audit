# DHIS2 Routine Health Facility Data Quality Audit & Immunization Dropout Analysis (SQL & Python)

[![Open In Colab](https://google.com)]([https://google.com](https://colab.research.google.com/github/contactrandyandy/dhis2-routine-immunization-sql-quality-audit/blob/main/DHIS2_Routine_Health_Facility_Data_Quality_Audit_%26_Immunization_Dropout_Analysis_(SQL_%26_Python).ipynb))

## 1. Project Overview
This repository demonstrates an end-to-end **Health Informatics** and **Monitoring & Evaluation (M&E)** workflow built with **SQL (`SQLite`)** and **Python**. Modeled on the **DHIS2 aggregate data structure** and the **WHO Data Quality Review (DQR) framework**, the pipeline audits routine facility reporting completeness, isolates internal consistency anomalies, and computes Expanded Programme on Immunization (EPI) dropout rates across Primary Health Centres (PHCs).

---

## 2. Core Competencies & Technical Workflow
* **Relational Health Database Modeling (SQL):** Designed a normalized star-schema structure (`dim_facilities` and `fact_monthly_immunization`) representing 20 PHCs across 4 Local Government Areas (LGAs) over 12 reporting cycles (`240` facility-month records).
* **WHO Data Quality Review (DQR) Auditing:** Authored SQL validation queries using conditional aggregation (`CASE WHEN`) to audit monthly reporting completeness and flag logic violations (`Penta3 > Penta1`) prior to indicator calculation.
* **M&E Indicator Computation (`CTEs` & `JOINs`):** Built SQL Common Table Expressions (`CTEs`) to filter out corrupted records and calculate facility-level **Penta1-to-Penta3 dropout rates**, automatically flagging sites breaching the **WHO 10% critical threshold**.
* **Reproducible BI & SQL Documentation:** Exported standalone `.sql` audit scripts, cleaned analytical CSVs, and a dual-panel 300-DPI visual scorecard.

---

## 3. Visual Scorecard & Key Findings

![DHIS2 DQR & Dropout Dashboard](dhis2_dqr_dropout_dashboard.png)

### Key Takeaways
* **Preventing Metric Distortion:** Isolating and excluding `4` internal consistency anomalies (`Penta3 > Penta1`) prior to aggregation ensured accurate facility dropout estimates.
* **Geographic Priority Targeting:** Facilities in **Alimosho** and **Ikorodu** exhibited dropout rates above the **10% WHO threshold**, identifying clear priority zones for defaulter-tracing interventions.

---

## 4. Repository Structure
```text
├── dhis2_routine_immunization_sql_quality_audit.ipynb   # Main Colab notebook (SQL + Python)
├── dhis2_dqr_audit_queries.sql                          # Standalone SQL DQR & CTE dropout queries
├── dhis2_dqr_dropout_dashboard.png                      # 300-DPI completeness & dropout scorecard
├── lga_dqr_completeness_audit.csv                       # Exported LGA data quality audit summary
├── facility_immunization_dropout_cleaned.csv            # Cleaned facility dropout performance table
└── README.md                                            # Project documentation & recommendations
```

---

## 5. Tech Stack & Standards
* **Database & Querying:** SQLite (`sqlite3`), SQL (`CTEs`, `JOIN`, `CASE WHEN`, aggregate validation)
* **Analytics & Visualization:** Python (`pandas`, `numpy`, `matplotlib`, `seaborn`), Google Colab
* **Health Information Standards:** DHIS2 Aggregate Data Model, WHO Data Quality Review (DQR) Framework
