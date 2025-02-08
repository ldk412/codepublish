-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述12：检查死锁情况（重新索引 pg_class 表）
-- 预期结果：预期失败（可能因锁升级导致死锁）
REINDEX TABLE pg_class; -- mapped, non-shared, critical