
-- ============================================================
-- 14. KULINER AND MAKANAN CONTRIBUTION BY REGION IN 2023
-- ============================================================
-- Purpose:
-- Measure the combined contribution of Kuliner and Makanan
-- to total projected MSMEs in each region in 2023.
--
-- Analysis:
-- 1. Calculate total projected MSMEs by region.
-- 2. Calculate combined projections for Kuliner and Makanan.
-- 3. Calculate their percentage contribution to each region.
-- ============================================================

SELECT
    nama_kabupaten_kota,
    SUM(proyeksi_jumlah_umkm) AS total_projected_msme,
    SUM(
        CASE
            WHEN kategori_usaha IN ('Kuliner', 'Makanan')
            THEN proyeksi_jumlah_umkm
            ELSE 0
        END
    ) AS kuliner_makanan_projected_msme,
    ROUND(
        SAFE_DIVIDE(
            SUM(
                CASE
                    WHEN kategori_usaha IN ('Kuliner', 'Makanan')
                    THEN proyeksi_jumlah_umkm
                    ELSE 0
                END
            ),
            SUM(proyeksi_jumlah_umkm)
        ) * 100,
        2
    ) AS combined_contribution_percentage
FROM
    `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
WHERE
    tahun = 2023
GROUP BY
    nama_kabupaten_kota
ORDER BY
    combined_contribution_percentage DESC,
    nama_kabupaten_kota;
