select
    l.listing_id,
    l.created_at,
    r.review_date
from {{ ref('dim_listings_cleansed') }} l
inner join {{ ref('fct_reviews') }} r
    on l.listing_id = r.listing_id
where r.review_date <= l.created_at::date