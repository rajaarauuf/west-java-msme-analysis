
-- ============================================================
-- 10. REGIONAL PROJECTED MSME GROWTH (2017–2023)
-- ============================================================
-- Purpose:
-- Measure long-term projected MSME growth across all
-- regencies and cities between 2017 and 2023.
--
-- Analysis:
-- 1. Calculate regional projections for 2017 and 2023.
-- 2. Calculate absolute growth.
-- 3. Calculate percentage growth.
-- 4. Rank regions by absolute growth.
-- ============================================================

WITH regional_years AS (
    SELECT
        nama_kabupaten_kota,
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
        nama_kabupaten_kota
),

growth_analysis AS (
    SELECT
        nama_kabupaten_kota,
        projected_msme_2017,
        projected_msme_2023,
        projected_msme_2023 - projected_msme_2017
            AS absolute_growth,
        SAFE_DIVIDE(
            projected_msme_2023 - projected_msme_2017,
            projected_msme_2017
        ) * 100 AS growth_percentage
    FROM
        regional_years
)

SELECT
    nama_kabupaten_kota,
    projected_msme_2017,
    projected_msme_2023,
    absolute_growth,
    ROUND(growth_percentage, 2) AS growth_percentage,
    RANK() OVER (
        ORDER BY absolute_growth DESC
    ) AS growth_rank
FROM
    growth_analysis
ORDER BY
    growth_rank;
