-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述15：检查死锁情况（重新索引 pg_class_oid_index 索引）
-- 预期结果：预期失败（可能因锁升级导致死锁）
REINDEX INDEX pg_class_oid_index; -- mapped, non-shared, critical