-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例28：测试带引号的 regnamespace 函数，成功
SELECT regnamespace('"pg_catalog"');
-- 预期结果：pg_catalog

