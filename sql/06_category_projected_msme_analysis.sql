
-- ============================================================
-- 06. CATEGORY PROJECTED MSME ANALYSIS
-- ============================================================
-- Purpose:
-- Analyze projected MSMEs by business category throughout
-- the 2017–2023 period.
--
-- Analysis:
-- 1. Calculate cumulative projected MSMEs by category.
-- 2. Calculate average annual projected MSMEs.
-- 3. Calculate each category's share of total projections.
-- 4. Rank categories by cumulative projected MSMEs.
--
-- Note:
-- Cumulative figures are sums of annual projections.
-- ============================================================

WITH category_totals AS (
    SELECT
        kategori_usaha,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme,
        SUM(proyeksi_jumlah_umkm) / 7.0
            AS average_annual_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    GROUP BY
        kategori_usaha
)

SELECT
    kategori_usaha,
    total_projected_msme,
    ROUND(average_annual_projected_msme, 2)
        AS average_annual_projected_msme,
    ROUND(
        SAFE_DIVIDE(
            total_projected_msme,
            SUM(total_projected_msme) OVER ()
        ) * 100,
        2
    ) AS contribution_percentage
FROM
    category_totals
ORDER BY
    total_projected_msme DESC;
