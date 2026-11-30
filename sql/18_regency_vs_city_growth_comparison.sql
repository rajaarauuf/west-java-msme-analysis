
-- ============================================================
-- 18. REGENCY VS CITY GROWTH COMPARISON (2017–2023)
-- ============================================================
-- Purpose:
-- Compare projected MSME growth between regencies and cities
-- over the 2017–2023 period.
--
-- Analysis:
-- 1. Aggregate projections by region and year.
-- 2. Classify regions into Regency and City.
-- 3. Aggregate projections by region type for 2017 and 2023.
-- 4. Calculate absolute and percentage growth.
-- ============================================================

WITH regional_yearly AS (
    SELECT
        nama_kabupaten_kota,
        tahun,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    WHERE
        tahun IN (2017, 2023)
    GROUP BY
        nama_kabupaten_kota,
        tahun
),

region_type_yearly AS (
    SELECT
        CASE
            WHEN STARTS_WITH(nama_kabupaten_kota, 'KABUPATEN')
                THEN 'Kabupaten'
            WHEN STARTS_WITH(nama_kabupaten_kota, 'KOTA')
                THEN 'Kota'
            ELSE 'Unknown'
        END AS region_type,
        tahun,
        SUM(total_projected_msme) AS total_projected_msme
    FROM
        regional_yearly
    GROUP BY
        region_type,
        tahun
),

growth_comparison AS (
    SELECT
        region_type,
        SUM(
            CASE
                WHEN tahun = 2017 THEN total_projected_msme
                ELSE 0
            END
        ) AS projected_msme_2017,
        SUM(
            CASE
                WHEN tahun = 2023 THEN total_projected_msme
                ELSE 0
            END
        ) AS projected_msme_2023
    FROM
        region_type_yearly
    GROUP BY
        region_type
)

SELECT
    region_type,
    projected_msme_2017,
    projected_msme_2023,
    projected_msme_2023 - projected_msme_2017
        AS absolute_growth,
    ROUND(
        SAFE_DIVIDE(
            projected_msme_2023 - projected_msme_2017,
            projected_msme_2017
        ) * 100,
        2
    ) AS growth_percentage
FROM
    growth_comparison
ORDER BY
    absolute_growth DESC;
