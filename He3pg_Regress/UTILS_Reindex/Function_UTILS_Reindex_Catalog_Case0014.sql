-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述14：检查死锁情况（重新索引 pg_database 表）
-- 预期结果：预期失败（可能因锁升级导致死锁）
REINDEX TABLE pg_database; -- mapped, shared, critical