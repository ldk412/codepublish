-- @testpoint: Regress, Function, Storage_Namespace
-- @owner: huangwei
-- 清理测试数据，预期成功
DROP SCHEMA test_ns_schema_renamed CASCADE;
-- NOTICE:  drop cascades to 2 other objects
-- DETAIL:  drop cascades to table test_ns_schema_renamed.abc
-- drop cascades to view test_ns_schema_renamed.abc_view
SELECT COUNT(*) FROM pg_class WHERE relnamespace =
    (SELECT oid FROM pg_namespace WHERE nspname = 'test_ns_schema_renamed');