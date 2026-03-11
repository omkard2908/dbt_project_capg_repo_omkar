{% macro omkar_snowpipe(args) %}
 
    {% set sqls %}
    create or replace pipe capg_snow_pipe_o 
    auto_ingest = true
    as
    copy into AWS_SF 
    from @capg_ext_stageomkar
    file_format = EXCITING
 
    {% endset %}
    {{ log("CREATED Snowpipe", info=true) }}
    {{ run_query(sqls) }}
{% endmacro %}