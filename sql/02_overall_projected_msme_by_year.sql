
-- ============================================================
-- 02. OVERALL PROJECTED MSMEs BY YEAR
-- ============================================================
-- Purpose:
-- Calculate the total projected number of MSMEs in West Java
-- for each year from 2017 to 2023.
--
-- Analysis:
-- 1. Aggregate projected MSME counts by year.
-- 2. Sort the results chronologically.
-- ============================================================

SELECT
    tahun,
    SUM(proyeksi_jumlah_umkm) AS total_projected_msme
FROM
    `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
GROUP BY
    tahun
ORDER BY
    tahun;
