select * from 
{{ref('dim_listings_cleansed')}} 
where minimum_nights < '{{ var("omkar_variable")}}'