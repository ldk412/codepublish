-- @testpoint: Regress, Function, Storage_Namespace
-- @owner: huangwei
-- 重命名模式并验证对象移动，预期成功
ALTER SCHEMA test_ns_schema_1 RENAME TO test_ns_schema_renamed;
SELECT COUNT(*) FROM pg_class WHERE relnamespace =
    (SELECT oid FROM pg_namespace WHERE nspname = 'test_ns_schema_1');