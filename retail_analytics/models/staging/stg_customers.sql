-- This is before fixing stg table. The test is failed because it has duplicates
--SELECT
--   id,
--   name,
--   country
-- FROM {{ source('raw', 'customers') }}


-- This is after fixing stg table. The test is passed because duplicates are removed
SELECT DISTINCT
  id,
  name,
  country
FROM {{ source('raw', 'customers') }}
