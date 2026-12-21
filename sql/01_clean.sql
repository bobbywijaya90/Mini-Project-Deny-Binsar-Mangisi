-- Tugas 3: bersihkan data staging menjadi clean_service_requests
-- Yang perlu ditangani (cari dulu buktinya dengan query!):
--   1. baris duplikat akibat input ulang
--   2. penulisan status yang berbeda-beda (selesai, Selesai, SELESAI, ...)
--   3. nilai kosong pada date_completed
--   4. tipe data: tanggal masih TEXT
-- Tulis alasan singkat setiap keputusan sebagai komentar.

-- TODO
-- Membersihkan data permintaan layanan.
-- Deduplikasi berdasarkan request_id.
-- Status distandarkan menggunakan TRIM dan LOWER.
-- Tanggal kosong diubah menjadi NULL.
-- CSV asli tetap dipertahankan.

DROP TABLE IF EXISTS clean_service_requests;

CREATE TABLE clean_service_requests AS
WITH deduplicated AS (
    SELECT DISTINCT ON (request_id)
        request_id,
        TRIM(unit_name) AS unit_name,
        TRIM(service_type) AS service_type,
        NULLIF(TRIM(date_received), '')::DATE
            AS date_received,
        NULLIF(TRIM(date_completed), '')::DATE
            AS date_completed,
        LOWER(TRIM(status)) AS status_normalized,
        TRIM(submission_channel) AS submission_channel
    FROM stg_service_requests
    ORDER BY request_id
)
SELECT
    request_id,
    unit_name,
    service_type,
    date_received,
    date_completed,
    CASE
        WHEN status_normalized = 'selesai'
            THEN 'Selesai'
        WHEN status_normalized = 'diproses'
            THEN 'Diproses'
        WHEN status_normalized = 'ditolak'
            THEN 'Ditolak'
        ELSE status_normalized
    END AS status,
    submission_channel
FROM deduplicated;
