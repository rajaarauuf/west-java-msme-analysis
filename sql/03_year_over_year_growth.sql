
-- ============================================================
-- 03. YEAR-OVER-YEAR GROWTH
-- ============================================================
-- Purpose:
-- Measure annual changes and year-over-year growth in
-- projected MSMEs across West Java.
--
-- Analysis:
-- 1. Calculate total projected MSMEs for each year.
-- 2. Use LAG() to retrieve the previous year's total.
-- 3. Calculate absolute and percentage growth.
-- ============================================================

WITH yearly_projection AS (
    SELECT
        tahun,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    GROUP BY
        tahun
),

growth_analysis AS (
    SELECT
        tahun,
        total_projected_msme,
        LAG(total_projected_msme) OVER (
            ORDER BY tahun
        ) AS previous_year_msme
    FROM
        yearly_projection
)

SELECT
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
    growth_analysis
ORDER BY
    tahun;
