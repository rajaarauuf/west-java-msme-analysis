# West Java MSME Analysis (2017–2023)

An exploratory data analysis of projected Micro, Small, and Medium Enterprises (MSMEs) across regencies, cities, and business categories in West Java, Indonesia, using Google BigQuery and Looker Studio.

## Project Overview

This project analyzes projected MSME data in West Java from 2017 to 2023 to understand its growth trends, regional distribution, and business category composition.

The analysis uses SQL in Google BigQuery for data cleaning, validation, and exploratory data analysis (EDA), with the findings presented through an interactive dashboard built in Google Looker Studio.

![West Java MSME Dashboard Overview](Images/dashboard_preview.png)

This project explores projected MSME growth, regional distribution, and business category composition across West Java from 2017 to 2023.

## Project Objectives

- Analyze projected MSME growth trends from 2017 to 2023.
- Identify regions with the highest projected MSME counts.
- Examine the distribution of projected MSMEs across business categories.
- Compare projected MSME distribution between regencies and cities.
- Identify key patterns and insights from the dataset.

## Dataset

**Dataset:** Proyeksi Jumlah Usaha Mikro Kecil Menengah (UMKM) Berdasarkan Kabupaten/Kota dan Kategori Usaha di Jawa Barat

- **Source:** Open Data Jabar
- **Data Provider:** Dinas Koperasi dan Usaha Kecil Provinsi Jawa Barat
- **Period:** 2017–2023
- **Geographic Coverage:** 27 regencies and cities in West Java
- **Business Categories:** 10 categories
- **Unit:** Units (Projected MSMEs)

The dataset contains 1,890 records covering 7 years, 27 regions, and 10 business categories.

## Tools & Technologies

- **Google BigQuery:** Data cleaning, validation, and SQL-based analysis.
- **SQL:** Data transformation, aggregation, and exploratory analysis.
- **Google Looker Studio:** Interactive dashboard and data visualization.
- **GitHub:** Project documentation and version control.

## Key Findings

1. **Overall Growth:** Projected MSMEs increased from 4,921,572 in 2017 to 7,055,666 in 2023, representing a 43.36% increase.

2. **Regional Distribution:** Kabupaten Bogor recorded the highest projected MSME count in 2023, with 570,944 units, followed by Kabupaten Bandung and Kota Bandung.

3. **Business Category Composition:** Kuliner and Makanan were the two largest categories, accounting for approximately 61.95% of projected MSMEs in 2023.

4. **Regency vs. City:** Regencies accounted for 77.35% of projected MSMEs in 2023, while cities accounted for 22.65%.

5. **Regional Growth Contribution:** Kabupaten Bogor contributed the largest share of absolute projected MSME growth between 2017 and 2023, at 8.09%.

## Dashboard Preview

Explore the interactive dashboard to discover projected MSME growth, regional comparisons, and business category distribution.

**[View Interactive Dashboard](https://datastudio.google.com/reporting/88298386-47fa-4648-abda-bf386b3729df)**

![West Java MSME Dashboard](Images/dashboard_preview.png)

## Repository Structure

```text
west-java-msme-analysis/
├── SQL/
│   ├── 01_create_cleaned_table.sql
│   ├── 02_overall_projected_msme_by_year.sql
│   └── ... (additional SQL analysis queries)
├── Images/
│   └── dashboard_preview.png
└── README.md
```

The SQL folder contains the data cleaning and exploratory analysis queries, with explanations and complete SQL statements for each analysis.

## Data Notes & Limitations

- All figures represent projected MSME counts, not verified actual business counts.
- Cumulative figures across multiple years represent the sum of annual projections and should not be interpreted as unique businesses.
- The consistent growth rates and category distributions across regions may reflect the dataset's projection methodology and should not automatically be interpreted as actual business patterns.
