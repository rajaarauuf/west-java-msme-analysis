
-- ============================================================
-- 16. CATEGORY GROWTH CONTRIBUTION (2017–2023)
-- ============================================================
-- Purpose:
-- Measure how much each business category contributes to
-- the overall increase in projected MSMEs between 2017
-- and 2023.
--
-- Analysis:
-- 1. Calculate category projections in 2017 and 2023.
-- 2. Calculate absolute growth for each category.
-- 3. Calculate each category's contribution to total growth.
-- 4. Rank categories by absolute growth.
-- ============================================================

WITH category_years AS (
    SELECT
        kategori_usaha,
        SUM(
            CASE
                WHEN tahun = 2017 THEN proyeksi_jumlah_umkm
                ELSE 0
            END
        ) AS projected_msme_2017,
        SUM(
            CASE
                WHEN tahun = 2023 THEN proyeksi_jumlah_umkm
                ELSE 0
            END
        ) AS projected_msme_2023
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    WHERE
        tahun IN (2017, 2023)
    GROUP BY
        kategori_usaha
),

category_growth AS (
    SELECT
        kategori_usaha,
        projected_msme_2017,
        projected_msme_2023,
        projected_msme_2023 - projected_msme_2017
            AS absolute_growth
    FROM
        category_years
)

SELECT
    kategori_usaha,
    projected_msme_2017,
    projected_msme_2023,
    absolute_growth,
    ROUND(
        SAFE_DIVIDE(
            absolute_growth,
            SUM(absolute_growth) OVER ()
        ) * 100,
        2
    ) AS growth_contribution_percentage,
    RANK() OVER (
        ORDER BY absolute_growth DESC
    ) AS growth_rank
FROM
    category_growth
ORDER BY
    growth_rank;
