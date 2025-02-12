-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 索引重建与表信息查询
REINDEX INDEX unlogged1_pkey;
REINDEX INDEX unlogged2_pkey;
SELECT relname, relkind, relpersistence FROM pg_class WHERE relname ~ '^unlogged\d' ORDER BY relname;
