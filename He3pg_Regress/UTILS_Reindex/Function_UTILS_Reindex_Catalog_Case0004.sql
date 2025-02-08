-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述4：重新索引 pg_database 表
-- 预期结果：成功
REINDEX TABLE pg_database; -- mapped, shared, critical