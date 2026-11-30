
-- ============================================================
-- 05. REGIONAL YEAR-OVER-YEAR GROWTH
-- ============================================================
-- Purpose:
-- Analyze annual projected MSME growth for each regency
-- and city in West Java.
--
-- Analysis:
-- 1. Aggregate projected MSMEs by region and year.
-- 2. Retrieve the previous year's projection using LAG().
-- 3. Calculate absolute and percentage growth by region.
-- ============================================================

WITH regional_yearly AS (
    SELECT
        nama_kabupaten_kota,
        tahun,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    GROUP BY
        nama_kabupaten_kota,
        tahun
),

regional_growth AS (
    SELECT
        nama_kabupaten_kota,
        tahun,
        total_projected_msme,
        LAG(total_projected_msme) OVER (
            PARTITION BY nama_kabupaten_kota
            ORDER BY tahun
        ) AS previous_year_msme
    FROM
        regional_yearly
)

SELECT
    nama_kabupaten_kota,
    tahun,
    total_projected_msme,
    previous_year_msme,
    total_projected_msme - previous_year_msme
        AS absolute_growth,
    ROUND(
        SAFE_DIVIDE(
            total_projected_msme - previous_year_msme,
            previous_year_msme
        ) * 100,
        2
    ) AS growth_percentage
FROM
    regional_growth
ORDER BY
    nama_kabupaten_kota,
    tahun;
