
-- ============================================================
-- 22. TOP 10 REGIONS BY PROJECTED MSMEs IN 2023
-- ============================================================
-- Purpose:
-- Identify the top 10 regencies and cities with the highest
-- projected MSME counts in West Java in 2023.
--
-- Analysis:
-- 1. Aggregate projected MSMEs by region for 2023.
-- 2. Calculate each region's contribution to the provincial total.
-- 3. Rank regions by projected MSME count.
-- 4. Return the top 10 regions.
-- ============================================================

WITH regional_totals AS (
    SELECT
        nama_kabupaten_kota,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    WHERE
        tahun = 2023
    GROUP BY
        nama_kabupaten_kota
)

SELECT
    nama_kabupaten_kota,
    total_projected_msme,
    ROUND(
        SAFE_DIVIDE(
            total_projected_msme,
            SUM(total_projected_msme) OVER ()
        ) * 100,
        2
    ) AS contribution_percentage
FROM
    regional_totals
ORDER BY
    total_projected_msme DESC
LIMIT 10;
