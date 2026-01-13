
  create view "AE_TEST_CASE"."analytics"."mart_retention_rate__dbt_tmp"
    
    
  as (
    -- Menghitung total pegawai baru, resign, dan bouncing hires per bulan
WITH retention_rate AS (
    SELECT
        tanggal,
        perusahaan,
        SUM(num_new_hires) AS num_new_hires,  
        SUM(num_resign) AS num_resign,            
        SUM(bouncing_hires) AS bouncing_hires     
    FROM "AE_TEST_CASE"."analytics"."int_monthly_event"
    GROUP BY 1, 2
),

-- Menghitung perubahan bersih pegawai per bulan
calc_net_change AS (
    SELECT
        *,
        num_new_hires + num_resign AS net_change   
    FROM retention_rate
),

-- Menghitung cumulative headcount per perusahaan
calc_cum_change AS (
    SELECT
        tanggal,
        perusahaan,
        num_resign,
        num_new_hires,
        net_change,
        bouncing_hires,
        SUM(net_change) OVER (
            PARTITION BY perusahaan
            ORDER BY tanggal
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cum_change   
    FROM calc_net_change
)

-- Menghasilkan mart retention_rate
SELECT
    tanggal,
    LAG(cum_change) OVER (PARTITION BY perusahaan ORDER BY tanggal) AS prev_cum_change,
    cum_change AS retaining,
    CASE
        WHEN LAG(cum_change) OVER (PARTITION BY perusahaan ORDER BY tanggal) = 0 THEN 1.0
        WHEN LAG(cum_change) OVER (PARTITION BY perusahaan ORDER BY tanggal) IS NULL THEN 1.0
        ELSE cum_change::FLOAT / LAG(cum_change) OVER (PARTITION BY perusahaan ORDER BY tanggal)
    END AS retention_rate,
    'monthly' AS dim

FROM calc_cum_change
ORDER BY perusahaan, tanggal
  );