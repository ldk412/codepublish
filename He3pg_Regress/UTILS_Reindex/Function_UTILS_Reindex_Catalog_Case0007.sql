-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述7：重新索引 pg_class_relname_nsp_index 索引
-- 预期结果：成功
REINDEX INDEX pg_class_relname_nsp_index; -- mapped, non-shared, non-critical