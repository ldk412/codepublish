-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述10：重新索引 pg_database_oid_index 索引
-- 预期结果：成功
REINDEX INDEX pg_database_oid_index; -- mapped, shared, critical