-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述2：重新索引 pg_index 表
-- 预期结果：成功
REINDEX TABLE pg_index; -- non-mapped, non-shared, critical