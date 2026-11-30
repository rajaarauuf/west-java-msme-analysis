
-- ============================================================
-- 07. CATEGORY YEAR-OVER-YEAR GROWTH
-- ============================================================
-- Purpose:
-- Examine annual changes in projected MSMEs for each
-- business category from 2017 to 2023.
--
-- Analysis:
-- 1. Aggregate projections by category and year.
-- 2. Retrieve previous year's projection using LAG().
-- 3. Calculate absolute and percentage growth.
-- ============================================================

WITH category_yearly AS (
    SELECT
        kategori_usaha,
        tahun,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    GROUP BY
        kategori_usaha,
        tahun
),

category_growth AS (
    SELECT
        kategori_usaha,
        tahun,
        total_projected_msme,
        LAG(total_projected_msme) OVER (
            PARTITION BY kategori_usaha
            ORDER BY tahun
        ) AS previous_year_msme
    FROM
        category_yearly
)

SELECT
    kategori_usaha,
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
    category_growth
ORDER BY
    kategori_usaha,
    tahun;
