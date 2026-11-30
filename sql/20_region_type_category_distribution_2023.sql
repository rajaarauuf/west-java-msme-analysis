
-- ============================================================
-- 20. REGION TYPE AND CATEGORY DISTRIBUTION IN 2023
-- ============================================================
-- Purpose:
-- Analyze projected MSME distribution by business category
-- across regencies and cities in 2023.
--
-- Analysis:
-- 1. Classify each region as Regency or City.
-- 2. Aggregate projections by region type and category.
-- 3. Calculate category shares within each region type.
-- 4. Calculate each region type's contribution to the
--    provincial total for each business category.
-- ============================================================

WITH region_category AS (
    SELECT
        CASE
            WHEN STARTS_WITH(nama_kabupaten_kota, 'KABUPATEN')
                THEN 'Kabupaten'
            WHEN STARTS_WITH(nama_kabupaten_kota, 'KOTA')
                THEN 'Kota'
            ELSE 'Unknown'
        END AS region_type,
        kategori_usaha,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    WHERE
        tahun = 2023
    GROUP BY
        region_type,
        kategori_usaha
)

SELECT
    region_type,
    kategori_usaha,
    total_projected_msme,
    ROUND(
        SAFE_DIVIDE(
            total_projected_msme,
            SUM(total_projected_msme) OVER (
                PARTITION BY region_type
            )
        ) * 100,
        2
    ) AS category_share_within_region_type,
    ROUND(
        SAFE_DIVIDE(
            total_projected_msme,
            SUM(total_projected_msme) OVER (
                PARTITION BY kategori_usaha
            )
        ) * 100,
        2
    ) AS region_type_share_within_category
FROM
    region_category
ORDER BY
    region_type,
    total_projected_msme DESC;
