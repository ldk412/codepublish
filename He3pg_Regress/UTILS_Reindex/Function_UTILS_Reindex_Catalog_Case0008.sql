-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述8：重新索引 pg_index_indexrelid_index 索引
-- 预期结果：成功
REINDEX INDEX pg_index_indexrelid_index; -- non-mapped, non-shared, critical