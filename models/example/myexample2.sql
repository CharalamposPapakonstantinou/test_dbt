{{ config(
    alias='filtered_entries_count'
) }}

SELECT
    COUNT(*) AS num_entries
FROM {{ ref('myexample') }}