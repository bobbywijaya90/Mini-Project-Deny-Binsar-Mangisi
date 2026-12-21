-- Tugas 6: tiga query validasi
--   1. jumlah baris: staging vs clean vs fact (berapa yang dibuang dan kenapa?)
--   2. rata-rata processing_days per unit
--   3. rata-rata processing_days per service_type

-- TODO
SELECT
    'STAGING' AS layer,
    COUNT(*) AS total_rows
FROM stg_service_requests

UNION ALL

SELECT
    'CLEAN',
    COUNT(*)
FROM clean_service_requests

UNION ALL

SELECT
    'FACT',
    COUNT(*)
FROM fact_service_request;
