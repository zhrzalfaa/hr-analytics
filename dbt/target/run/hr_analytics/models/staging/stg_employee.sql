
  create view "AE_TEST_CASE"."analytics"."stg_employee__dbt_tmp"
    
    
  as (
    SELECT
    "NIK_KARYAWAN" AS nik_karyawan,
    "PERUSAHAAN" AS perusahaan,
    "HIRE_DATE"::DATE AS hire_date,
    "TERMINATION_DATE"::DATE AS termination_date,
    DATE_TRUNC('month', "HIRE_DATE"::DATE)::DATE AS hire_month,
    DATE_TRUNC('month', "TERMINATION_DATE"::DATE)::DATE AS resign_month,
    CASE
        WHEN "TERMINATION_DATE" IS NOT NULL THEN 1
        ELSE 0
    END AS is_resign,
    "STATUS" AS status
FROM "AE_TEST_CASE"."analytics_raw_data"."daftar_pegawai"
  );