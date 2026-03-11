{% macro  omkar_materlized_view(args) %}
 
    {% set var %}
 
create or replace materialized view omkar_mv 
as 
(
    select * from {{ref('dim_host_cleansed')}}
)
    {% endset %}
    {% do run_query(var) %}
 
{% endmacro %}