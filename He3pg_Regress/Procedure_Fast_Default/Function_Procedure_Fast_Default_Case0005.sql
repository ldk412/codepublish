-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 创建函数 log_rewrite，预期成功
CREATE FUNCTION log_rewrite() RETURNS event_trigger
    LANGUAGE plpgsql AS
'
    declare
        this_schema text;
    begin
        select into this_schema relnamespace::regnamespace::text
        from pg_class
        where oid = pg_event_trigger_table_rewrite_oid();
        if this_schema = ''fast_default''
        then
            RAISE NOTICE ''rewriting table % for reason %'',
                pg_event_trigger_table_rewrite_oid()::regclass,
                pg_event_trigger_table_rewrite_reason();
        end if;
    end;
';