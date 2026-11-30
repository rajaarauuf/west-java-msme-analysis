
-- ============================================================
-- 15. BUSINESS CATEGORY RANKING IN 2023
-- ============================================================
-- Purpose:
-- Rank business categories based on their projected MSME
-- counts in West Java in 2023.
--
-- Analysis:
-- 1. Aggregate projected MSMEs by business category.
-- 2. Calculate each category's share of the provincial total.
-- 3. Rank categories from highest to lowest projection.
-- ============================================================

WITH category_totals AS (
    SELECT
        kategori_usaha,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    WHERE
        tahun = 2023
    GROUP BY
        kategori_usaha
)

SELECT
    kategori_usaha,
    total_projected_msme,
    ROUND(
        SAFE_DIVIDE(
            total_projected_msme,
            SUM(total_projected_msme) OVER ()
        ) * 100,
        2
    ) AS contribution_percentage,
    RANK() OVER (
        ORDER BY total_projected_msme DESC
    ) AS category_rank
FROM
    category_totals
ORDER BY
    category_rank;
