-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例32：测试带引号的 to_regnamespace 函数，成功
SELECT to_regnamespace('"pg_catalog"');
-- 预期结果：pg_catalog

