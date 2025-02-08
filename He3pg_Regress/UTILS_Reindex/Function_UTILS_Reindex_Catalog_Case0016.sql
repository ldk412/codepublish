-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述16：检查死锁情况（重新索引 pg_database_oid_index 索引）
-- 预期结果：预期失败（可能因锁升级导致死锁）
REINDEX INDEX pg_database_oid_index; -- mapped, shared, critical