{{ config (materialized = 'view') }}
with src_hosts as (
    select * from {{ ref('src_hosts') }}
)
select 
    host_id,   
    nvl(hosts_name, 'Anaonymus') as hosts_name,
    IS_SUPERHOST,
    CREATED_AT,
    UPDATED_AT
from src_hosts