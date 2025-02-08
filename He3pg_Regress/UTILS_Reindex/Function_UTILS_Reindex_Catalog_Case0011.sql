-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述11：重新索引 pg_shdescription_o_c_index 索引
-- 预期结果：成功
REINDEX INDEX pg_shdescription_o_c_index; -- mapped, shared, non-critical