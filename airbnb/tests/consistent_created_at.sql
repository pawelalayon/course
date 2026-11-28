select
    r.*
from
    {{ ref('fct_reviews') }} AS r
inner join
    {{ ref('dim_listings_cleansed') }} AS l
        on r.listing_id = l.listing_id
where
    r.review_date < l.created_at