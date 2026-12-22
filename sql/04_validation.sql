-- Tugas 6: tiga query validasi
--   1. jumlah baris: staging vs clean vs fact (berapa yang dibuang dan kenapa?)
--   2. rata-rata processing_days per unit
--   3. rata-rata processing_days per service_type

-- TODO

SELECT
    u.unit_name,

    COUNT(f.request_id) AS total_request,

    COUNT(f.processing_days) AS completed_request,

    COUNT(*) FILTER (
        WHERE f.processing_days IS NULL
    ) AS incomplete_request,

    ROUND(
        AVG(f.processing_days)::NUMERIC,
        2
    ) AS avg_processing_days

FROM fact_service_request f

JOIN dim_unit u
    ON f.unit_key = u.unit_key

GROUP BY u.unit_name

ORDER BY u.unit_name;

SELECT
    s.service_type,

    COUNT(f.request_id) AS total_request,

    COUNT(f.processing_days) AS completed_request,

    COUNT(*) FILTER (
        WHERE f.processing_days IS NULL
    ) AS incomplete_request,

    ROUND(
        AVG(f.processing_days)::NUMERIC,
        2
    ) AS avg_processing_days

FROM fact_service_request f

JOIN dim_service_type s
    ON f.service_type_key = s.service_type_key

GROUP BY s.service_type

ORDER BY s.service_type;
