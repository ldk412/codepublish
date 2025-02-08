-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述9：重新索引 pg_index_indrelid_index 索引
-- 预期结果：成功
REINDEX INDEX pg_index_indrelid_index; -- non-mapped, non-shared, non-critical