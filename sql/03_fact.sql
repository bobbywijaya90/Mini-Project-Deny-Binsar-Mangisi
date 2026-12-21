-- Tugas 5: fact_service_request
--   grain           : satu permohonan layanan
--   deduplikasi     : satu baris per request_id
--   foreign key     : unit_key (versi unit yang berlaku pada date_received), service_type_key
--   measure         : processing_days = date_completed - date_received (NULL jika belum selesai)

-- TODO
-- =========================================
-- FACT SERVICE REQUEST
-- Grain: satu baris per request_id
-- =========================================

DROP TABLE IF EXISTS fact_service_request;

CREATE TABLE fact_service_request AS
SELECT
    c.request_id,
    u.unit_key,
    s.service_type_key,
    c.date_received,
    c.date_completed,
    c.status,
    c.submission_channel,

    CASE
        WHEN c.date_completed IS NOT NULL
        THEN c.date_completed - c.date_received
        ELSE NULL
    END AS processing_days

FROM clean_service_requests c

LEFT JOIN dim_unit u
    ON u.unit_name = c.unit_name
    AND c.date_received >= u.valid_from
    AND c.date_received <= u.valid_to

LEFT JOIN dim_service_type s
    ON s.service_type = c.service_type;

-- Memeriksa jumlah transaksi
SELECT COUNT(*)
FROM fact_service_request;

-- Memeriksa duplikasi request_id
SELECT
    request_id,
    COUNT(*)
FROM fact_service_request
GROUP BY request_id
HAVING COUNT(*) > 1;

-- Memeriksa unit_key yang tidak ditemukan
SELECT COUNT(*)
FROM fact_service_request
WHERE unit_key IS NULL;

-- Memeriksa service_type_key yang tidak ditemukan
SELECT COUNT(*)
FROM fact_service_request
WHERE service_type_key IS NULL;
