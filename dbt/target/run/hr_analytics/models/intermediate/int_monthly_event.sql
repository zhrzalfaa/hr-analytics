
  create view "AE_TEST_CASE"."analytics"."int_monthly_event__dbt_tmp"
    
    
  as (
    --Menghitung karyawan baru perbulan
SELECT
    hire_month AS tanggal,
    perusahaan,
    COUNT(*) AS num_new_hires,
    0 AS num_resign,
    0 AS bouncing_hires
FROM "AE_TEST_CASE"."analytics"."int_employee"
GROUP BY 1, 2

--Menghitung karyawan resign perbulan
UNION ALL

SELECT
    resign_month AS tanggal,
    perusahaan,
    0 AS num_new_hires,
    COUNT(*) * -1 AS num_resign,
    COUNT(*) FILTER (
        WHERE hire_month = resign_month
    ) AS bouncing_hires
FROM "AE_TEST_CASE"."analytics"."int_employee"
WHERE resign_month IS NOT NULL
GROUP BY 1, 2
  );