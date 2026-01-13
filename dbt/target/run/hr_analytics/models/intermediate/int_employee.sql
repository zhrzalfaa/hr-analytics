
  create view "AE_TEST_CASE"."analytics"."int_employee__dbt_tmp"
    
    
  as (
    --Mengambil data karyawan untuk membuat kolom bulan hire dan bulan resign
SELECT
    nik_karyawan,
    perusahaan,
    hire_date::DATE AS hire_date,
    termination_date::DATE AS termination_date,
    DATE_TRUNC('month', hire_date::DATE)::DATE AS hire_month,
    DATE_TRUNC('month', termination_date::DATE)::DATE AS resign_month,
    CASE
        WHEN termination_date IS NOT NULL THEN 1
        ELSE 0
    END AS is_resign
FROM "AE_TEST_CASE"."analytics"."stg_employee"
  );