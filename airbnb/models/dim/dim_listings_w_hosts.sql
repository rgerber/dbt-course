with h as (
    select * from {{ ref('dim_hosts_cleansed') }}
),
l as (
    select * from {{ ref('dim_listings_cleansed') }}
)

select
      l.listing_id
    , l.listing_name
    , l.room_type
    , l.minimum_nights
    , l.price
    , l.host_id
    , h.hosts_name
    , h.IS_SUPERHOST as host_is_superhost
    , l.CREATED_AT
    , greatest(l.UPDATED_AT, h.UPDATED_AT ) as update_at
from l
left outer join h
    on h.host_id = l.host_id