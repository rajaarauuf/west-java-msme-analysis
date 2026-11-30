
-- ============================================================
-- 19. REGIONAL CONTRIBUTION TO TOTAL PROJECTED MSME GROWTH
-- ============================================================
-- Purpose:
-- Identify the regions contributing the most to the overall
-- projected MSME growth between 2017 and 2023.
--
-- Analysis:
-- 1. Calculate regional projections in 2017 and 2023.
-- 2. Calculate absolute growth for each region.
-- 3. Calculate each region's contribution to total growth.
-- 4. Rank regions by absolute growth contribution.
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

regional_growth AS (
    SELECT
        nama_kabupaten_kota,
        projected_msme_2017,
        projected_msme_2023,
        projected_msme_2023 - projected_msme_2017
            AS absolute_growth
    FROM
        regional_years
)

SELECT
    nama_kabupaten_kota,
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
    regional_growth
ORDER BY
    growth_rank;
