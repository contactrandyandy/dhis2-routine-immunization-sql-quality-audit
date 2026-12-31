-- WHO DQR Completeness & Consistency Audit
SELECT 
    f.lga_name AS LGA,
    COUNT(m.submission_id) AS expected_reports,
    SUM(m.report_submitted) AS submitted_reports,
    ROUND(100.0 * SUM(m.report_submitted) / COUNT(m.submission_id), 1) AS completeness_pct,
    SUM(CASE WHEN m.report_submitted = 1 AND m.penta3_doses > m.penta1_doses THEN 1 ELSE 0 END) AS consistency_errors
FROM dim_facilities f
JOIN fact_monthly_immunization m ON f.facility_id = m.facility_id
GROUP BY f.lga_name
ORDER BY completeness_pct ASC, consistency_errors DESC;

-- Facility Penta1-to-Penta3 Dropout Rate Calculation
WITH clean_facility_totals AS (
    SELECT 
        f.facility_id,
        f.facility_name,
        f.lga_name,
        SUM(m.penta1_doses) AS total_penta1,
        SUM(m.penta3_doses) AS total_penta3,
        SUM(m.measles1_doses) AS total_measles1
    FROM dim_facilities f
    JOIN fact_monthly_immunization m ON f.facility_id = m.facility_id
    WHERE m.report_submitted = 1 
      AND m.penta3_doses <= m.penta1_doses -- Exclude internal consistency errors
    GROUP BY f.facility_id, f.facility_name, f.lga_name
)
SELECT 
    facility_id,
    facility_name,
    lga_name,
    total_penta1,
    total_penta3,
    ROUND(100.0 * (total_penta1 - total_penta3) / total_penta1, 1) AS penta_dropout_pct,
    CASE 
        WHEN (100.0 * (total_penta1 - total_penta3) / total_penta1) > 10.0 THEN 'HIGH DROPOUT (>10%)'
        ELSE 'Within WHO Target (<=10%)'
    END AS who_benchmark_status
FROM clean_facility_totals
ORDER BY penta_dropout_pct DESC;
