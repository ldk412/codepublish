-- @testpoint: Regress, Function, SQL_Comments, 测试注释中包含SQL语句
-- @owner: sunhuiying 
--step1：测试注释中包含SQL语句；expect：失败（SQL语句不会执行）
/* This is an example of SQL which should not execute:
 * select 'multi-line';
 */
-- 预期结果：注释中的SQL语句不会执行，不会返回任何数据