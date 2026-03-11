{% snapshot scd_listings_check_5 %}
 
{{
    config(
        target_schema= 'DBT_DEPLOY_SCHEMA',
        unique_key= 'id',
        strategy= 'check',
        check_cols= 'all',
        hard_deletes= 'invalidate'
    )
}}
 
 
select * from {{source('RAW_SOURCE_LAYER','LISTINGS')}}
 
{% endsnapshot %}