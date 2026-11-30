
-- ============================================================
-- 08. REGIONAL CATEGORY DISTRIBUTION
-- ============================================================
-- Purpose:
-- Examine the distribution of projected MSMEs across
-- business categories in each regency and city.
--
-- Analysis:
-- 1. Aggregate projections by region and category.
-- 2. Calculate each category's contribution within its region.
-- 3. Rank categories within each region.
-- ============================================================

WITH regional_category AS (
    SELECT
        nama_kabupaten_kota,
        kategori_usaha,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    GROUP BY
        nama_kabupaten_kota,
        kategori_usaha
)

SELECT
    nama_kabupaten_kota,
    kategori_usaha,
    total_projected_msme,
    ROUND(
        SAFE_DIVIDE(
            total_projected_msme,
            SUM(total_projected_msme) OVER (
                PARTITION BY nama_kabupaten_kota
            )
        ) * 100,
        2
    ) AS category_contribution_percentage,
    RANK() OVER (
        PARTITION BY nama_kabupaten_kota
        ORDER BY total_projected_msme DESC
    ) AS category_rank
FROM
    regional_category
ORDER BY
    nama_kabupaten_kota,
    category_rank;
