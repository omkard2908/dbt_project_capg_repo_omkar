select * from
{{ ref('dim_listings_cleansed') }} 
where listing_id is null