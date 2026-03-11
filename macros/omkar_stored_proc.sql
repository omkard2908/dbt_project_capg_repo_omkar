{% macro omkar_stored_proc(args)  %}
    {% set sqls %}
CREATE OR REPLACE PROCEDURE sp_omkar_proc()
    RETURNS STRING
    LANGUAGE SQL
    AS
    $$
    DECLARE
      row_count INT;
    BEGIN
      SELECT COUNT(*) INTO row_count FROM {{ ref('dim_host_cleansed') }};
      RETURN 'Row count in: ' || row_count;
    END;
    $$;
    {% endset %}
    {{ log("CREATING STORE PROCEDURE: RUNNING BUNCH OF QUERIES ", info=true) }}
    {{ run_query(sqls) }}
{% endmacro %}