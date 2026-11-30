
-- ============================================================
-- 21. TOP BUSINESS CATEGORIES BY REGION TYPE IN 2023
-- ============================================================
-- Purpose:
-- Identify the leading business categories in regencies
-- and cities based on projected MSMEs in 2023.
--
-- Analysis:
-- 1. Classify regions as Regency or City.
-- 2. Aggregate projected MSMEs by region type and category.
-- 3. Calculate category contribution within each region type.
-- 4. Rank categories separately for each region type.
-- 5. Retrieve the top three categories in each group.
-- ============================================================

WITH category_totals AS (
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
),

ranked_categories AS (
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
        ) AS category_contribution_percentage,
        RANK() OVER (
            PARTITION BY region_type
            ORDER BY total_projected_msme DESC
        ) AS category_rank
    FROM
        category_totals
)

SELECT
    region_type,
    kategori_usaha,
    total_projected_msme,
    category_contribution_percentage,
    category_rank
FROM
    ranked_categories
WHERE
    category_rank <= 3
ORDER BY
    region_type,
    category_rank;
