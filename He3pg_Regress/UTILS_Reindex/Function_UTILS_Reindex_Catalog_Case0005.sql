-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述5：重新索引 pg_shdescription 表
-- 预期结果：成功
REINDEX TABLE pg_shdescription; -- mapped, shared, non-critical