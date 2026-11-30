
-- ============================================================
-- 13. KULINER VS MAKANAN BY REGION IN 2023
-- ============================================================
-- Purpose:
-- Compare projected MSMEs in the Kuliner and Makanan
-- categories across all regions in 2023.
--
-- Analysis:
-- 1. Aggregate projections for both categories by region.
-- 2. Calculate their combined projected MSME count.
-- 3. Calculate the ratio of Kuliner to Makanan.
-- 4. Rank regions by their combined projections.
-- ============================================================

SELECT
    nama_kabupaten_kota,
    SUM(
        CASE
            WHEN kategori_usaha = 'Kuliner'
            THEN proyeksi_jumlah_umkm
            ELSE 0
        END
    ) AS kuliner_projected_msme,
    SUM(
        CASE
            WHEN kategori_usaha = 'Makanan'
            THEN proyeksi_jumlah_umkm
            ELSE 0
        END
    ) AS makanan_projected_msme,
    SUM(
        CASE
            WHEN kategori_usaha IN ('Kuliner', 'Makanan')
            THEN proyeksi_jumlah_umkm
            ELSE 0
        END
    ) AS combined_projected_msme,
    ROUND(
        SAFE_DIVIDE(
            SUM(
                CASE
                    WHEN kategori_usaha = 'Kuliner'
                    THEN proyeksi_jumlah_umkm
                    ELSE 0
                END
            ),
            SUM(
                CASE
                    WHEN kategori_usaha = 'Makanan'
                    THEN proyeksi_jumlah_umkm
                    ELSE 0
                END
            )
        ),
        2
    ) AS kuliner_to_makanan_ratio
FROM
    `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
WHERE
    tahun = 2023
    AND kategori_usaha IN ('Kuliner', 'Makanan')
GROUP BY
    nama_kabupaten_kota
ORDER BY
    combined_projected_msme DESC;
