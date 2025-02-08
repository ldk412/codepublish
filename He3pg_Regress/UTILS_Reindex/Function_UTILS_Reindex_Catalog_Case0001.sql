-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述1：重新索引 pg_class 表
-- 预期结果：成功
REINDEX TABLE pg_class; -- mapped, non-shared, critical