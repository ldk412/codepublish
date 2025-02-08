-- @testpoint: Regress, Function, UTILS_Reindex_Catalog
-- @owner: wuxiaofeng 
-- 用例描述3：重新索引 pg_operator 表
-- 预期结果：成功
REINDEX TABLE pg_operator; -- non-mapped, non-shared, critical