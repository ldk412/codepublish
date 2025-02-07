-- @testpoint: Regress, Function, SQL_Comments, 测试嵌套注释中包含SQL语句
-- @owner: sunhuiying 
--step1：测试嵌套注释中包含SQL语句；expect：失败（SQL语句不会执行）
/*
SELECT 'trailing' as x1; -- inside block comment
*/
/* This block comment surrounds a query which itself has a block comment...
SELECT /* embedded single line */ 'embedded' AS x2;
*/
-- 预期结果：注释中的SQL语句不会执行，不会返回任何数据