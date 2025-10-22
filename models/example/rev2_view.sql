{{ 
config(

materialized='view',
alias='view_rev_2_only'

)
}}


SELECT *
FROM workspace.default.entries
WHERE revision=2 