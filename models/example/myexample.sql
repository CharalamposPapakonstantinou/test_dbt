{{ config(
    alias='filtered_entries_by_revision',
    materialized='incremental',
    unique_key='entry_id'  

) }}


SELECT job_specialty,
       case when job_specialty='WAITERS' then 2 else revision end as revision,
       entry_created_at,
       entry_updated_at,
       educational_level,
       job_type,
       work_experience,
       salary,
       specialty_group_name,
       entry_id
FROM workspace.default.entries;