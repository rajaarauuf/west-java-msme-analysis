
-- ============================================================
-- 01. CREATE CLEANED TABLE
-- ============================================================
-- Purpose:
-- Create a cleaned version of the raw MSME dataset by
-- standardizing data types, handling missing province codes,
-- and removing unnecessary whitespace from text fields.
--
-- Data Source:
-- west-java-msme-analysis-2026.msme_analytics.msme_raw
--
-- Output Table:
-- west-java-msme-analysis-2026.msme_analytics.msme_cleaned
--
-- Data Cleaning Steps:
-- 1. Preserve the original record ID.
-- 2. Replace the missing province code with 32.
-- 3. Convert province and regency/city codes into STRING.
-- 4. Remove leading and trailing whitespace from text fields.
-- 5. Preserve the original projected MSME values and years.
-- ============================================================

CREATE OR REPLACE TABLE
  `west-java-msme-analysis-2026.msme_analytics.msme_cleaned`
AS
SELECT
  id,
  CAST(COALESCE(kode_provinsi, 32) AS STRING) AS kode_provinsi,
  TRIM(nama_provinsi) AS nama_provinsi,
  CAST(kode_kabupaten_kota AS STRING) AS kode_kabupaten_kota,
  TRIM(nama_kabupaten_kota) AS nama_kabupaten_kota,
  TRIM(kategori_usaha) AS kategori_usaha,
  proyeksi_jumlah_umkm,
  TRIM(satuan) AS satuan,
  tahun
FROM
  `west-java-msme-analysis-2026.msme_analytics.msme_raw`;
