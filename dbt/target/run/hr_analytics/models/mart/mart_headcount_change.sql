
  create view "AE_TEST_CASE"."analytics"."mart_headcount_change__dbt_tmp"
    
    
  as (
    --Menghitung perubahan jumlah pegawai setiap bulan
WITH headcount_change AS (
    -- Mengambil total new hires, resign, dan bouncing hires per perusahaan per bulan
    SELECT
        tanggal,                      
        perusahaan,                 
        SUM(num_new_hires) AS num_new_hires,  
        SUM(num_resign) AS num_resign,         
        SUM(bouncing_hires) AS bouncing_hires  
    FROM "AE_TEST_CASE"."analytics"."int_monthly_event"
    GROUP BY tanggal, perusahaan
),

calc_net_change AS (
    -- Menghitung perubahan bersih (net change) setiap bulan
    SELECT
        *,
        num_new_hires + num_resign AS net_change 
    FROM headcount_change
),

calc_cum_change AS (
    -- Menghitung cumulative change (jumlah pegawai sampai bulan ini)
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

SELECT
    tanggal,                                           
    num_resign,                                      
    num_new_hires,                                 
    cum_change,                                      
    net_change,                                     
    bouncing_hires,                                   
    LAG(cum_change) OVER (PARTITION BY perusahaan ORDER BY tanggal) AS prev_cum_change,
    'monthly' AS dim                                
FROM calc_cum_change
ORDER BY perusahaan, tanggal
  );