
-- ============================================================
-- 11. LEADING BUSINESS CATEGORY BY REGION IN 2023
-- ============================================================
-- Purpose:
-- Identify the leading business category in each regency
-- and city based on projected MSMEs in 2023.
--
-- Analysis:
-- 1. Aggregate projected MSMEs by region and category.
-- 2. Calculate category contribution within each region.
-- 3. Rank categories in descending order.
-- 4. Select the highest-ranked category per region.
-- ============================================================

WITH regional_category AS (
    SELECT
        nama_kabupaten_kota,
        kategori_usaha,
        SUM(proyeksi_jumlah_umkm) AS total_projected_msme
    FROM
        `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
    WHERE
        tahun = 2023
    GROUP BY
        nama_kabupaten_kota,
        kategori_usaha
),

ranked_categories AS (
    SELECT
        nama_kabupaten_kota,
        kategori_usaha,
        total_projected_msme,
        ROUND(
            SAFE_DIVIDE(
                total_projected_msme,
                SUM(total_projected_msme) OVER (
                    PARTITION BY nama_kabupaten_kota
                )
            ) * 100,
            2
        ) AS category_contribution_percentage,
        RANK() OVER (
            PARTITION BY nama_kabupaten_kota
            ORDER BY total_projected_msme DESC
        ) AS category_rank
    FROM
        regional_category
)

SELECT
    nama_kabupaten_kota,
    kategori_usaha,
    total_projected_msme,
    category_contribution_percentage,
    category_rank
FROM
    ranked_categories
WHERE
    category_rank = 1
ORDER BY
    total_projected_msme DESC;
