-- Tugas 4: tabel dimensi
--   dim_unit         : SCD Type 2, satu unit berganti nama di tengah periode
--                      (lihat stg_unit_mapping: valid_from, valid_to)
--   dim_service_type : satu baris per jenis layanan
-- Gunakan surrogate key.

-- TODO
-- =========================================
-- DIMENSION UNIT
-- SCD TYPE 2
-- =========================================

DROP TABLE IF EXISTS dim_unit CASCADE;

CREATE TABLE dim_unit (
    unit_key BIGINT GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,
    unit_code VARCHAR(20) NOT NULL,
    unit_name VARCHAR(200) NOT NULL,
    parent_unit VARCHAR(200),
    valid_from DATE NOT NULL,
    valid_to DATE NOT NULL,
    is_current BOOLEAN NOT NULL
);

INSERT INTO dim_unit (
    unit_code,
    unit_name,
    parent_unit,
    valid_from,
    valid_to,
    is_current
)
SELECT
    unit_code,
    REGEXP_REPLACE(
        TRIM(unit_name),
        ' Sekretariat Kementerian$',
        ''
    ),
    parent_unit,
    valid_from::DATE,
    valid_to::DATE,
    valid_to::DATE = DATE '9999-12-31'
FROM stg_unit_mapping;

-- Memeriksa hasil dim_unit
SELECT *
FROM dim_unit
ORDER BY unit_code, valid_from;


-- =========================================
-- DIMENSION SERVICE TYPE
-- =========================================

DROP TABLE IF EXISTS dim_service_type CASCADE;

CREATE TABLE dim_service_type (
    service_type_key BIGINT GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,
    service_type VARCHAR(200) NOT NULL UNIQUE
);

INSERT INTO dim_service_type (service_type)
SELECT DISTINCT service_type
FROM clean_service_requests
WHERE service_type IS NOT NULL
ORDER BY service_type;

-- Memeriksa hasil dim_service_type
SELECT *
FROM dim_service_type
ORDER BY service_type_key;
