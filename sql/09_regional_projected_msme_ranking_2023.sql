
-- ============================================================
-- 09. REGIONAL PROJECTED MSME RANKING IN 2023
-- ============================================================
-- Purpose:
-- Rank regencies and cities based on projected MSME counts
-- in 2023.
--
-- Analysis:
-- 1. Aggregate projected MSMEs by region for 2023.
-- 2. Calculate each region's contribution to the provincial total.
-- 3. Rank regions from highest to lowest projection.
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
    ) AS contribution_percentage,
    RANK() OVER (
        ORDER BY total_projected_msme DESC
    ) AS regional_rank
FROM
    regional_totals
ORDER BY
    regional_rank;
