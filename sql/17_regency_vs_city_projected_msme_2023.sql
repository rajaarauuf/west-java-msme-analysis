
-- ============================================================
-- 17. REGENCY VS CITY PROJECTED MSMEs IN 2023
-- ============================================================
-- Purpose:
-- Compare projected MSME counts between regencies and cities
-- in West Java in 2023.
--
-- Analysis:
-- 1. Aggregate projected MSMEs for each region.
-- 2. Classify regions into Regency and City.
-- 3. Calculate total and average projections by region type.
-- 4. Calculate each region type's contribution to the total.
--
-- Note:
-- Average projections are calculated per region, not per
-- individual category record.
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
),

region_type_totals AS (
    SELECT
        CASE
            WHEN STARTS_WITH(nama_kabupaten_kota, 'KABUPATEN')
                THEN 'Kabupaten'
            WHEN STARTS_WITH(nama_kabupaten_kota, 'KOTA')
                THEN 'Kota'
            ELSE 'Unknown'
        END AS region_type,
        nama_kabupaten_kota,
        total_projected_msme
    FROM
        regional_totals
)

SELECT
    region_type,
    COUNT(*) AS total_regions,
    SUM(total_projected_msme) AS total_projected_msme,
    ROUND(AVG(total_projected_msme), 2)
        AS average_projected_msme_per_region,
    ROUND(
        SAFE_DIVIDE(
            SUM(total_projected_msme),
            SUM(SUM(total_projected_msme)) OVER ()
        ) * 100,
        2
    ) AS contribution_percentage
FROM
    region_type_totals
GROUP BY
    region_type
ORDER BY
    total_projected_msme DESC;
