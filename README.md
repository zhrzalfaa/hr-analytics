# HR Analytics - dbt Project

## Overview 
Project untuk menganalisis perubahan headcount dan retention rate karyawan secara bulanan. 

## Metrics
1. Headcount Change
 Perubahan jumlah pegawai bulanan dengan kolom:
  - tanggal, num_resign, num_new_hires, cum_change, net_change, bouncing_hires, previous_cum_change, dim 
2. Retention Rate 
 Tingkat retensi pegawai bulanan dengan kolom: 
 - tanggal, previous_cum_change, retaining, retention_rate, dim 

## Retention Rate Table

![Retention Rate](aseets/retention_rate.png)


## Headcount Change Table

![Headcount Change](aseets/headcount_change.png)
 
## Instalasi DBT
bash
# Install dbt
pip install dbt-core dbt-postgres

# Run dbt
dbt seed
dbt run

## Key Features 
- **3-tier architecture**: staging, intermediate, mart 
- **Window functions** untuk cumulative calculations 
- **Clean SQL** dengan CTEs 

## Sample Queries
sql
-- Headcount Change
SELECT * FROM analytics.mart_headcount_change 
ORDER BY tanggal DESC LIMIT 10;

-- Retention Rate
SELECT * FROM analytics.mart_retention_rate 
ORDER BY tanggal DESC LIMIT 10;

## License 
This project is created for technical assessment purposes only.
