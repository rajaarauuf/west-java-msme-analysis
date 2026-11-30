
-- ============================================================
-- 04. REGIONAL PROJECTED MSME ANALYSIS
-- ============================================================
-- Purpose:
-- Analyze the cumulative and average annual projected MSME
-- counts across 27 regencies and cities in West Java.
--
-- Analysis:
-- 1. Aggregate projected MSMEs by region.
-- 2. Calculate cumulative projections for 2017–2023.
-- 3. Calculate the average annual projected MSME count.
-- 4. Rank regions by cumulative projected MSMEs.
--
-- Note:
-- Cumulative figures represent the sum of annual projections,
-- not the number of unique businesses.
-- ============================================================

SELECT
    nama_kabupaten_kota,
    SUM(proyeksi_jumlah_umkm) AS total_projected_msme_2017_2023,
    ROUND(
        AVG(yearly_total),
        2
    ) AS average_annual_projected_msme
FROM (
    SELECT
        nama_kabupaten_kota,
        tahun,
        SUM(proyeksi_jumlah_umkm) AS yearly_total
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    GROUP BY
        nama_kabupaten_kota,
        tahun
)
GROUP BY
    nama_kabupaten_kota
ORDER BY
    total_projected_msme_2017_2023 DESC;
